From: "icyrockcom" <icyrockcom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citrix-workspace: 24.11.0.85 -> 25.03.0.66
Date: Thu, 15 May 2025 12:48:39 +0000
Message-ID: <406193.c2883699350@nixpkgs.nixlore.dev>
In-Reply-To: <406193@nixpkgs.nixlore.dev>
References: <406193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406193#issuecomment-2883699350
X-GitHub-Login: icyrockcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flacks Interesting, it seems to be working without issues for me so far.

```
May 14 04:19:21 ruin citrix-adapter[6255]: Failed to connect with logd.
May 14 04:19:21 ruin citrix-icasessionmgr[6264]: Failed to connect with logd.
```

This is normal if you don't have logd running, in which case it logs into the systemd journal log. You can start it manually by running:

```
/nix/store/a4195pns3czpjdc7lqwax3jys1iaapl0-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/ctxcwalogd
```

but that should not have changed in this release. If you look at previous logs (e.g. with `journalctl --since 2025-05-10|grep logd`), you should see the same with previous releases.

The other two log lines I'm not sure what the issue is. If you enable debug logging using:

```
/nix/store/a4195pns3czpjdc7lqwax3jys1iaapl0-citrix-workspace-25.03.0.66/opt/citrix-icaclient/util/configmgr
```

does it show anything else useful?
