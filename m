From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Fri, 22 Nov 2024 16:46:49 +0000
Message-ID: <287105.rc1854275411@nixpkgs.nixlore.dev>
In-Reply-To: <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev> <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#discussion_r1854275411
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -609,23 +609,41 @@ sub multiLineList {
> [...]
> +    enable = true;
> +    networks = {
> +      # Use lower indices for additional profiles, since networkd
> +      # only ever applies the first matching configuration profile
> +      # to an interface.
> +      "99-autoconfig-ether" = {
> +        matchConfig = {
> +          Kind = "!*";

I haven't used nspawn, but an incus/lxc container can have a kind of `veth` which will fail this check.
