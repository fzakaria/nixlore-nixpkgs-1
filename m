From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Wed, 10 Dec 2025 16:19:53 +0000
Message-ID: <403310.rc2607328341@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274911150@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274911150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2607328341
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +    users.groups = optionalAttrs (cfg.group == "amule") {
> +      amule = { };
> +    };
> 
> -    users.groups = lib.mkIf (cfg.user == null) [
> -      {
> -        name = "amule";
> -        gid = config.ids.gids.amule;

I didn't realize I removed this! Thanks for noticing, I'm re-adding it. Ditto for the `uid`.
