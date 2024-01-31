From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Wed, 31 Jan 2024 12:58:01 +0000
Message-ID: <268133.rc1472787321@nixpkgs.nixlore.dev>
In-Reply-To: <268133.rc1471761252@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.rc1471761252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1472787321
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/db-rest.nix b/nixos/modules/services/misc/db-rest.nix
> @@ -0,0 +1,187 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !(cfg.redis.createLocally && (cfg.redis.host != null || cfg.redis.port != null));
> +        message = ''
> +          <option>services.db-rest.redis.createLocally</option> and redis network connection (<option>services.db-rest.redis.host</option> or <option>services.db-rest.redis.port</option>) enabled. Disable either of them.

Oh TIL thanks, i copied this from *somewhere* 
i don't remember
