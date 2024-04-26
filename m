From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-startupitem: add `prependExtraArgs` and `appendExtraArgs`
Date: Fri, 26 Apr 2024 00:00:51 +0000
Message-ID: <284161.rc1580267167@nixpkgs.nixlore.dev>
In-Reply-To: <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
References: <284161@nixpkgs.nixlore.dev> <284161.patch.c9de424f8727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284161#discussion_r1580267167
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-startupitem/default.nix b/pkgs/build-support/make-startupitem/default.nix
> @@ -22,6 +23,9 @@ stdenv.mkDerivation {
>      mkdir -p $out/etc/xdg/autostart
>      target=${name}.desktop
>      cp ${package}/share/applications/${srcPrefix}${name}.desktop $target
> +    ${lib.optionalString (extraArgs != []) ''
> +      sed -i '/Exec=.*/ s/$/ ${lib.escapeRegex (lib.escapeShellArgs extraArgs)}/' $target

I just know some applications put all positional arguements at the end so the field codes will often need to stay at the end of commands; perhaps we should have a `extraBeforeArgs` and `extraAfterArgs`?

sed has extended regex support `-r` so we can capture the command and existing args (including field codes) as distinct groups. 
```
# Group 1 becomes the Exec=
# Group 2 becomes the base executable command or path.
# Group 3 becomes the existing arguments.
sed -r "s/(Exec=)([^\s]*)\s(.*)/\1\2 \3/" myapp.desktop
```
