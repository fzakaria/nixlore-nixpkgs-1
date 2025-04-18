From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: patch IPsec strongswan binary path
Date: Fri, 18 Apr 2025 10:23:09 +0000
Message-ID: <337447.rc2050458881@nixpkgs.nixlore.dev>
In-Reply-To: <337447.rc2036707752@nixpkgs.nixlore.dev>
References: <337447@nixpkgs.nixlore.dev> <337447.rc2036707752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337447#discussion_r2050458881
X-GitHub-Login: K900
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

Look at how it's handled in `postFixup` in other packages.
