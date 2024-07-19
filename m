From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polyml: fix LINK path in `polyc` script
Date: Fri, 19 Jul 2024 18:30:39 +0000
Message-ID: <328280.rc1684809342@nixpkgs.nixlore.dev>
In-Reply-To: <328280.rc1684785006@nixpkgs.nixlore.dev>
References: <328280@nixpkgs.nixlore.dev> <328280.rc1684785006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328280#discussion_r1684809342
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

Also I think `lib.getExe'` is more appropriate in this case (it’s equivalent to `${getBin p}/bin/${name}` that we do here).
