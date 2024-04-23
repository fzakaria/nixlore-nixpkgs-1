From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: apply basic systemd hardening
Date: Tue, 23 Apr 2024 13:53:29 +0000
Message-ID: <306241.rc1576306249@nixpkgs.nixlore.dev>
In-Reply-To: <306241.patch.48711087cde0@nixpkgs.nixlore.dev>
References: <306241@nixpkgs.nixlore.dev> <306241.patch.48711087cde0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306241#discussion_r1576306249
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
> @@ -26,6 +27,15 @@ buildGoModule {
>    };
>    vendorHash = "sha256-pYeHqYd2cCOVQlD1r2lh//KC+732H0lj1fPDBr+W8qA=";
>  
> +  patches = [
> +    # Reverts "cmd/tailscaled/tailscaled.service: revert recent hardening"
> +    (fetchpatch {
> +      url = "https://github.com/tailscale/tailscale/commit/2889fabaefc50040507ead652d6d2b212f476c2b.patch";

As per the commit message, it says it broke `Debain Stretch`, did it cause any impact to NixOS ?
