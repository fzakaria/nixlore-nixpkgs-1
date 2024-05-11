From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.18 -> 12.19, 13.14 -> 13.15, 14.11 -> 14.12, 15.6 -> 15.7, 16.2 -> 16.3, fix CVE-2024-4317 for 14+
Date: Sat, 11 May 2024 11:31:33 +0000
Message-ID: <310580.rc1597432930@nixpkgs.nixlore.dev>
In-Reply-To: <310580.rc1597284693@nixpkgs.nixlore.dev>
References: <310580@nixpkgs.nixlore.dev> <310580.rc1597284693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310580#discussion_r1597432930
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -516,6 +516,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `erlang_node_short_name`, `erlang_node_name`, `port` and `options` configuration parameters are gone, and have been replaced with an `environment` parameter.
>      Use the appropriate [environment variables](https://hexdocs.pm/livebook/readme.html#environment-variables) inside `environment` to configure the service instead.
>  
> +- `postgresql_12` will be EOL on Nov. 14 2024 which is within the lifetime of 24.05. Thus it has been dropped.
> +

> I'd argue for everyone who still wants to use v12 its much more of a problem security-wise if they stop updating nixpkgs for half a year instead

I disagree with that conclusion: with that reasoning we could keep virtually any unmaintained software in nixpkgs to allow users to upgrade.

> If v12 is dropped we are effectively blocked from updating nixpkgs. It's not easily possible to add an override for v12, because I don't know how to deal with that removed patch, which was specific for v12, in an override.

Fwiw there are at least two approaches here:
* using nixos-23.11 for just postgresql_12
* vendor the patch and the expression

---

But given that policy you do have a point.

An alternative would be to say we keep postgresql_12, but we set clear expectations: if anything bad happens after Nov 14 (i.e. the last minor it'll get) and I can't find the patch very quickly / can't apply it w/o conflicts it'll be marked as insecure immediately.

Not entirely sure yet, but I think that seems good. We should document it though.

Thoughts @mweinelt @NixOS/nixos-release-managers ?
