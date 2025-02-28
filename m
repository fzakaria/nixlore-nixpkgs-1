From: "TheColorman" <TheColorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Feb 2025 11:44:27 +0000
Message-ID: <287923.c2690437550@nixpkgs.nixlore.dev>
In-Reply-To: <287923@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690437550
X-GitHub-Login: TheColorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does one ensure that qBittorrent performs the proper migrations when `migrationVersion` is set declaratively and the upstream `migrationVersion` changes? And how does one ensure that this migration only happens once, and not at every launch as @06kellyjac mentioned?

-------- Original Message --------
On 28/2/25 11:12, undefined-landmark  wrote:

> Thanks for the quick check! So if I understand things correctly:
>
> - MigrationVersion keeps track of the configuration file version.
> - If it is not set, or if it's old, qBittorrent will update configuration keys and values where necessary.
> - To avoid this check on startup, MigrationVerison should be added to the declarative config.
>
> - If not an unnecessary check will be done. This might slow down startup but, as far as I can tell, doesn't have any other large consequences.
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690253671), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AEME3S2IQER65XQVCJSDMKT2SAZAJAVCNFSM6AAAAABDDGKLXGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMOJQGI2TGNRXGE).
> You are receiving this because you are subscribed to this thread.Message ID: ***@***.***>
>
> [undefined-landmark]undefined-landmark left a comment [(NixOS/nixpkgs#287923)](https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690253671)
>
> Thanks for the quick check! So if I understand things correctly:
>
> - MigrationVersion keeps track of the configuration file version.
> - If it is not set, or if it's old, qBittorrent will update configuration keys and values where necessary.
> - To avoid this check on startup, MigrationVerison should be added to the declarative config.
>
> - If not an unnecessary check will be done. This might slow down startup but, as far as I can tell, doesn't have any other large consequences.
>
> —
> Reply to this email directly, [view it on GitHub](https://github.com/NixOS/nixpkgs/pull/287923#issuecomment-2690253671), or [unsubscribe](https://github.com/notifications/unsubscribe-auth/AEME3S2IQER65XQVCJSDMKT2SAZAJAVCNFSM6AAAAABDDGKLXGVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDMOJQGI2TGNRXGE).
> You are receiving this because you are subscribed to this thread.Message ID: ***@***.***>

@github.com>
