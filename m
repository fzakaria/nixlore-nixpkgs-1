From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-generate-config: generate networkd profiles; networking: disable useDHCP by default
Date: Sat, 08 Jun 2024 18:53:07 +0000
Message-ID: <287105.rc1632089920@nixpkgs.nixlore.dev>
In-Reply-To: <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
References: <287105@nixpkgs.nixlore.dev> <287105.patch.6c0ddb0bd2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287105#discussion_r1632089920
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -598,23 +598,39 @@ sub multiLineList {
> [...]
> +    enable = true;
> +    networks = {
> +      # Use lower numbers for additional profiles, since networkd
> +      # processes these alphanumerically and every interface will only
> +      # ever use its first match.
> +      "99-autoconfig-ether" = {
> +        matchConfig.Type = [
> +          "ether"

I think we also want `Kind = !*` here.

See https://github.com/systemd/systemd/commit/e5188e4f9b814b89f5c89624c0762e3ecba7bd11
