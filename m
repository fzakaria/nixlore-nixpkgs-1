From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: patch IPsec strongswan binary path
Date: Thu, 10 Apr 2025 07:38:51 +0000
Message-ID: <337447.rc2036707752@nixpkgs.nixlore.dev>
In-Reply-To: <337447.patch.6a1f95b56c6f@nixpkgs.nixlore.dev>
References: <337447@nixpkgs.nixlore.dev> <337447.patch.6a1f95b56c6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337447#discussion_r2036707752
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

Actually, these probably need to be explicitly propagated, otherwise refscan will miss them due to UTF-16.
