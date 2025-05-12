From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sta: unbreak on darwin
Date: Mon, 12 May 2025 02:51:27 +0000
Message-ID: <406304.rc2083734512@nixpkgs.nixlore.dev>
In-Reply-To: <406304.patch.baf6ebeba5f6@nixpkgs.nixlore.dev>
References: <406304@nixpkgs.nixlore.dev> <406304.patch.baf6ebeba5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406304#discussion_r2083734512
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/sta/package.nix b/pkgs/by-name/st/sta/package.nix
> @@ -16,8 +17,28 @@ stdenv.mkDerivation {
> [...]
> +    ./tester
> +
> +    popd
> +
> +    runHook postCheck
> +  '';
> +
>    meta = with lib; {

Consider removing with lib; as it increases eval time while we're at all this. Certainly not required.
