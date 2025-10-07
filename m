From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-nm: patch IPsec strongswan binary path
Date: Tue, 07 Oct 2025 22:58:10 +0000
Message-ID: <337447.rc2412115637@nixpkgs.nixlore.dev>
In-Reply-To: <337447.rc2036707752@nixpkgs.nixlore.dev>
References: <337447@nixpkgs.nixlore.dev> <337447.rc2036707752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337447#discussion_r2412115637
X-GitHub-Login: LunNova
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

Something like this:

https://github.com/NixOS/nixpkgs/blob/40106ff1a407e29641e821f9249b0c0e12047dc5/pkgs/kde/plasma/kde-gtk-config/default.nix#L40-L44

Nix can't find the embedded UTF-16 strings when looking for referenced store paths. We need to separately add these paths to $out/nix-support as plain strings so Nix understands them.
