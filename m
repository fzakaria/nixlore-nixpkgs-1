From: "traxys" <traxys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fittrackee: init
Date: Sun, 22 Sep 2024 16:55:46 +0000
Message-ID: <342424.rc1770593950@nixpkgs.nixlore.dev>
In-Reply-To: <342424.patch.b75f97b57cf3@nixpkgs.nixlore.dev>
References: <342424@nixpkgs.nixlore.dev> <342424.patch.b75f97b57cf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342424#discussion_r1770593950
X-GitHub-Login: traxys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fittrackee.nix b/nixos/modules/services/web-apps/fittrackee.nix
> @@ -0,0 +1,171 @@
> [...]
> +  cfg = config.services.fittrackee;
> +
> +  commonService = {
> +    wantedBy = [ "multi-user.target" ];
> +    after = [
> +      "network.target"
> +      "postgresql.service"
> +      "redis.service"

If I understand correctly redis in nixos uses sub-instances (`services.redis.services`), shouldn't this module define a server dedicated to fit-trackee?
