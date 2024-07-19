From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 18:17:03 +0000
Message-ID: <328280.rc1684785006@nixpkgs.nixlore.dev>
In-Reply-To: <328280.patch.27480289f373@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.patch.27480289f373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684785006
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -39,6 +46,11 @@ stdenv.mkDerivation rec {
>      runHook postCheck
>    '';
>  
> +  preInstall = ''
> +    substituteInPlace polyc \
> +      --replace-fail "LINK=\"$CXX\"" "LINK=\"$(type -P ${lib.getBin hostCC}/bin/c++)\""
> +  '';

We can do this in `postPatch` for `polyc.in` (replace `LINK=@CXX@`).
https://github.com/polyml/polyml/blob/a71e81c152470d53bdcaff767fb7305d6908a9a1/polyc.in#L5

Also we don’t need `type -P` in this case because we are not doing `PATH` lookup.
