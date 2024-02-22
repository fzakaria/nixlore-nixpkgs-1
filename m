From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stereotool: init at 10.21
Date: Thu, 22 Feb 2024 10:12:54 +0000
Message-ID: <288992.rc1498997379@nixpkgs.nixlore.dev>
In-Reply-To: <288992.rc1491428801@nixpkgs.nixlore.dev>
References: <288992@nixpkgs.nixlore.dev> <288992.rc1491428801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288992#discussion_r1498997379
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stereotool/package.nix b/pkgs/by-name/st/stereotool/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    runHook preInstall
> +    install -Dm755 alsa $out/bin/stereo_tool_gui
> +    wrapProgram $out/bin/stereo_tool_gui --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
> +    install -Dm755 jack $out/bin/stereo_tool_gui_jack
> +    wrapProgram $out/bin/stereo_tool_gui_jack --prefix PATH : ${lib.makeBinPath [ libsForQt5.kdialog ]}
> +    install -Dm755 cmd $out/bin/stereo_tool_cmd
> +    mkdir -p $out/share/icons/hicolor/48x48/apps
> +    cp ${ ./stereo-tool-icon.png } $out/share/icons/hicolor/48x48/apps/stereo-tool-icon.png

Ahaha. The reason is quite simple. We are building a list of terms like:
```
[ 42 43 44 ]
```
(in practice, `42`, `43` and `44` are replaced with the derivation pointing to the downloaded files, but it is not needed here to understand the syntax). What we do right now, first is to cut this list in two parts, one independent of the architecture (`42` in our example), and two that differs depending on the architecture (`43` and `44`). We can combine two lists into a single list via `++`, like in:
```
[ 42 ] ++ [ 43 44 ]
```
Then, it costs nothing to add a parenthesis, like `1 + 1` is the same as `1 + (1)`, so similarly, we can equivalently write the above as:
```
[ 42 ] ++ ( [ 43 44 ] )
```
I guess you would never write `1 + (1` right? It is the precise reason why the parenthesis above must be added a the very end of the expression. Not too complicated right?

You might wonder here, why we bother adding a parenthesis. The reason is that we will complexify the right part, as it is not always `[ 43 44 ]`: if the `system` is different, it might be like `[ 143 144 ]`. The trick here is to obtain this list via a "dictionary" if you write:
```
let mydict = {
  "x86_64-linux" = [ 43 44];
  "aarch64-linux" = [ 143 144];
};
```
then `mydict."x86_64-linux"` will be equal to `[43 44]`, hence `mydict.${stdenv.hostPlatform.system}` will be equal to `[ 43 44 ]` if the system is `x86_64-linux` and `[ 143 144 ]` if the system is `aarch64-linux`. But writing:
```
let mydict = {
  "x86_64-linux" = [ 43 44];
  "aarch64-linux" = [ 143 144];
}; in
mydict.${stdenv.hostPlatform.system}
```
is a bit long, so we can simplify it by writting everything in a single line like in:
```
# This outputs either [ 43 44 ] or [ 143 144 ]:
{
  "x86_64-linux" = [ 43 44];
  "aarch64-linux" = [ 143 144];
}.${stdenv.hostPlatform.system}
```
The only problem now is that it might fail if the platform is not listed (like what happens if `system` is `aarch64-darwin`?). The syntax in nix is to add `or (throw "Unsupported system: ${stdenv.hostPlatform.system}")` to raise an error if the lookup to the dictionary is empty. Hence, we get:
```
# This outputs either [ 43 44 ] or [ 143 144 ]:
{
  "x86_64-linux" = [ 43 44];
  "aarch64-linux" = [ 143 144];
}.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
```
Since this expression still evaluates to `[ 43 44 ]` or alike, we can replace the `[ 43 44 ]` in `[ 42 ] ++ ( [ 43 44 ] )` with this expression, giving us:
```
[ 42 ] ++ (
  {
    "x86_64-linux" = [ 43 44];
    "aarch64-linux" = [ 143 144];
  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}"))
```
(see, we have two `))` at the end, as expected). The very first and very last parenthesis are not superfluous anymore, as now the inner expression is more complex (similarly, we cannot remove the parenthesis in `2 * (2 + 3)` as it is not the same as `2 * 2 + 3`). Is it a bit clearer?
