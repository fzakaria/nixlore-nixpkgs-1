From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Tue, 03 Dec 2024 10:13:46 +0000
Message-ID: <358078.rc1867432989@nixpkgs.nixlore.dev>
In-Reply-To: <358078.rc1867277837@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev> <358078.rc1867277837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#discussion_r1867432989
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -32,6 +35,16 @@ vimUtils.buildVimPlugin {
>      mkdir -p target/release
>      ln -s ${blink-fuzzy-lib}/lib/libblink_cmp_fuzzy.${libExt} target/release/libblink_cmp_fuzzy.${libExt}
>    '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "vimPlugins.blink-cmp.blink-fuzzy-lib";
> +    };

`nix-update` doesn't use `passthru.updateScipt`, it is used by [r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/#r-ryantm) to figure out what arguments pass to `nix-update`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates

```
~/dev/nixpkgs/review master ❯ gh pr checkout 358078
~/dev/nixpkgs/review add-blink-update-script ❯ nix repl
Lix 2.92.0-dev-pre20241129-2e5780e
Type :? for help.
nix-repl> :l .
Added 23011 variables.

nix-repl> vimPlugins.blink-cmp.passthru.updateScript
[
  "/nix/store/mj2yymgya1s5hqvpm7k1y4vxlzy26qxw-nix-update-1.7.0/bin/nix-update"
  "vimPlugins.blink-cmp.blink-fuzzy-lib"
]
```
