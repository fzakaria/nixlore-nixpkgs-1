From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: remove network-interfaces.target
Date: Sun, 24 Dec 2023 15:05:30 +0000
Message-ID: <272169.rc1435841982@nixpkgs.nixlore.dev>
In-Reply-To: <272169.patch.9e2cd6f8728c@nixpkgs.nixlore.dev>
References: <272169@nixpkgs.nixlore.dev> <272169.patch.9e2cd6f8728c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272169#discussion_r1435841982
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -41,6 +41,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  
>  - Invidious has changed its default database username from `kemal` to `invidious`. Setups involving an externally provisioned database (i.e. `services.invidious.database.createLocally == false`) should adjust their configuration accordingly. The old `kemal` user will not be removed automatically even when the database is provisioned automatically.(https://github.com/NixOS/nixpkgs/pull/265857)
>  
> +- The legacy and long deprecated systemd target `network-interfaces.target` has been removed.

```suggestion
- The legacy and long deprecated systemd target `network-interfaces.target` has been removed. Use the `network.target` instead.
```

I think since it was basically just wrapping that, and `network.target` has those exact semantics (network interfaces are now available) this is a sound recommendation.
