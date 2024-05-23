From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Thu, 23 May 2024 18:38:25 +0000
Message-ID: <289582.rc1612153669@nixpkgs.nixlore.dev>
In-Reply-To: <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev> <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#discussion_r1612153669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -631,6 +630,13 @@ in {
> 
>    config = lib.mkIf cfg.enable (lib.mkMerge [{
>      assertions = [
> +      {
> +        assertion = !redisActuallyCreateLocally -> (cfg.redis.host != "127.0.0.1" && cfg.redis.port != null);
> +        message = ''
> +          <option>services.mastodon.redis.host</option> and <option>services.mastodon.redis.port</option>
> +            needs to be set if <option>services.mastodon.redis.createLocally</option> is not enabled.

```suggestion
          `services.mastodon.redis.host` and `services.mastodon.redis.port` need to be set if `services.mastodon.redis.createLocally` is not enabled.
```
