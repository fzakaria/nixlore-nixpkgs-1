From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/redis: enable vmOverCommit by defaul; don't disable transparent hugepages
Date: Sun, 28 Apr 2024 19:05:12 +0000
Message-ID: <301064.rc1582292233@nixpkgs.nixlore.dev>
In-Reply-To: <301064.rc1571992749@nixpkgs.nixlore.dev>
References: <301064@nixpkgs.nixlore.dev> <301064.rc1571992749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301064#discussion_r1582292233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -265,6 +265,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - `hare` may now be cross-compiled. For that to work, however, `haredoc` needed to stop being built together with it. Thus, the latter is now its own package with the name of `haredoc`.
>  
> +- `services.redis.vmOverCommit` now defaults to `true` and no longer enforces Transparent Hugepages to be disabled as long as they are set to `madvise`.



madvise is the kernel default and redis only works with that. If anything else is set the following error should be triggered

https://github.com/redis/redis/blob/f95031c4733078788063de775c968b6dc85522c0/src/syscheck.c#L160-L164

https://www.kernel.org/doc/html/v4.18/admin-guide/mm/transhuge.html#:~:text=the%20near%20future.-,madvise,-will%20enter%20direct
