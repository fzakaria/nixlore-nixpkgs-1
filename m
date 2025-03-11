From: "phiadaarr" <phiadaarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: 0.36.0 -> 0.37.1
Date: Tue, 11 Mar 2025 11:13:50 +0000
Message-ID: <388941.rc1989005674@nixpkgs.nixlore.dev>
In-Reply-To: <388941.rc1988881979@nixpkgs.nixlore.dev>
References: <388941@nixpkgs.nixlore.dev> <388941.rc1988881979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388941#discussion_r1989005674
X-GitHub-Login: phiadaarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -21,19 +26,34 @@ buildPythonPackage rec {
> [...]
> +  postInstall = ''
> +    mkdir -p $out/include
> +    cp -r ${src}/src/ducc0 $out/include
> +  '';
> +
>    DUCC0_OPTIMIZATION = "portable-strip";
>  
>    meta = with lib; {

Okay, sure. Then I delete it. I hope that `with lib.maintainers` is still okay. I think it makes the maintainers list more readable. But please let me know if I should change that as well.
