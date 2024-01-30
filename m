From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/db-rest: init
Date: Tue, 30 Jan 2024 18:34:55 +0000
Message-ID: <268133.rc1471761252@nixpkgs.nixlore.dev>
In-Reply-To: <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
References: <268133@nixpkgs.nixlore.dev> <268133.patch.8785ef0a2d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268133#discussion_r1471761252
X-GitHub-Login: h7x4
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

These docs seems to be formatted as docbook. This was deprecated in favor of commonmark about a year ago or something.

You can read more about the new format here if you'd like: https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#syntax

```suggestion
          {option}`services.db-rest.redis.createLocally` and redis network connection ({option}`services.db-rest.redis.host` or {option}`services.db-rest.redis.port`) enabled. Disable either of them.
```
