From: "AchmadFathoni" <AchmadFathoni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: patch IPsec strongswan binary path
Date: Tue, 07 Oct 2025 20:35:20 +0000
Message-ID: <337447.rc2411841309@nixpkgs.nixlore.dev>
In-Reply-To: <337447.rc2036707752@nixpkgs.nixlore.dev>
References: <337447@nixpkgs.nixlore.dev> <337447.rc2036707752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337447#discussion_r2411841309
X-GitHub-Login: AchmadFathoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-nm/default.nix b/pkgs/kde/plasma/plasma-nm/default.nix
> @@ -6,13 +6,14 @@
> [...]
>  mkKdeDerivation {
>    pname = "plasma-nm";
>  
>    patches = [
> -    (replaceVars ./0002-openvpn-binary-path.patch {
> -      inherit openvpn;
> +    (replaceVars ./0000-binary-path.patch {
> +      inherit openvpn strongswan;

The result of this pr is .so file and `warpPorgram` wont work as in `postFixup` I see in this repo. Do you have more concrete example? Should I use `postPatch` instead?
