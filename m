From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: apply basic systemd hardening
Date: Tue, 23 Apr 2024 16:01:17 +0000
Message-ID: <306241.rc1576513580@nixpkgs.nixlore.dev>
In-Reply-To: <306241.rc1576306249@nixpkgs.nixlore.dev>
References: <306241@nixpkgs.nixlore.dev> <306241.rc1576306249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306241#discussion_r1576513580
X-GitHub-Login: Guanran928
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

It seems like it broke Debian 9 because it is using an older version of systemd, which does not support the hardening options used here.

For example `LockPersonality=` was added in systemd v235, but Debian 9 is using systemd 232.  

NixOS 23.11 is using s-d v254, and I think we should be fine here. 
Reverting this commit makes `systemd-analyze tailscaled.service`'s score went down from `9.6 UNSAFE 😨` to `7.7 EXPOSED 🙁`

There was also some discussion here:
- https://github.com/tailscale/tailscale/pull/1071#issuecomment-751476320
- https://github.com/tailscale/tailscale/issues/77#issuecomment-1030740447
