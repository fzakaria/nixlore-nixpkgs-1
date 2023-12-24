From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-sliding-sync: rename, init dendrite
Date: Sun, 24 Dec 2023 13:11:19 +0000
Message-ID: <276407.rc1435823774@nixpkgs.nixlore.dev>
In-Reply-To: <276407.rc1435811725@nixpkgs.nixlore.dev>
References: <276407@nixpkgs.nixlore.dev> <276407.rc1435811725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276407#discussion_r1435823774
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -59,6 +59,10 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> +- `services.matrix-synapse.sliding-sync` is renamed to `services.matrix-sliding-sync`.
> +   neither the nixos module nor the sliding-sync implementation is synapse

> It depends on the synapse database.

No it doesn't.
The sliding sync proxy uses Client-Server API endpoints and keeps state in a local database.
That database has nothing to do with synapse's database. It's a totally different one.

Note how we create a different database here (and don't re-use synapse's):
https://github.com/NixOS/nixpkgs/blob/dd7a35f7a1af4a1901dbc0df97501bc69b2eab61/nixos/modules/services/matrix/matrix-sliding-sync.nix#L74-L81
