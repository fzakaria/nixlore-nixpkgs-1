From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add option redis.passwordFile
Date: Fri, 16 Feb 2024 20:06:05 +0000
Message-ID: <289353.rc1492936315@nixpkgs.nixlore.dev>
In-Reply-To: <289353.patch.c1a97e1f4993@nixpkgs.nixlore.dev>
References: <289353@nixpkgs.nixlore.dev> <289353.patch.c1a97e1f4993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289353#discussion_r1492936315
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -623,6 +631,13 @@ in {
> 
>    config = lib.mkIf cfg.enable (lib.mkMerge [{
>      assertions = [
> +      {
> +        assertion = redisActuallyCreateLocally -> (!cfg.redis.enableUnixSocket || cfg.redis.passwordFile == null);
> +        message = ''
> +          <option>services.mastodon.redis.enableUnixSocket</option> needs to be disable if
> +            <option>services.mastodon.redis.passwordFile</option> enabled.

```suggestion
          <option>services.mastodon.redis.enableUnixSocket</option> needs to be disabled if
            <option>services.mastodon.redis.passwordFile</option> is used.
```
