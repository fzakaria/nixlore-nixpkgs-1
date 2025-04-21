From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Mon, 21 Apr 2025 21:48:25 +0000
Message-ID: <361571.rc2053034997@nixpkgs.nixlore.dev>
In-Reply-To: <361571.rc2053023897@nixpkgs.nixlore.dev>
References: <361571@nixpkgs.nixlore.dev> <361571.rc2053023897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361571#discussion_r2053034997
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pihole-ftl.md b/nixos/modules/services/networking/pihole-ftl.md
> @@ -0,0 +1,124 @@
> [...]
> +```nix
> +{
> +  services.pihole-ftl = {
> +    enable = true;
> +    queryLogDeleter.enable = true;
> +    lists = [
> +      {
> +        url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";

I disagree here - one of the nice things about Pihole is that it can update these adlists imperatively, to keep them up to date. e.g. StevenBlack's adlist gets updated ~every few days.

While you can possibly use NixOS auto-updates with nixpkgs-unstable to achieve something similar, providing a live URL is the standard way to use Pihole, so users will probably want to do the same.
