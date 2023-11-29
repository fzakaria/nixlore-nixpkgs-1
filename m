From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: remove explicit tmpfiles invocation
Date: Wed, 29 Nov 2023 06:41:37 +0000
Message-ID: <269983.c1831306854@nixpkgs.nixlore.dev>
In-Reply-To: <269983@nixpkgs.nixlore.dev>
References: <269983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269983#issuecomment-1831306854
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be that services expect to be started *after* `systemd-tmpfiles-setup.service` is complete. Normally, they are, because `systemd-tmpfiles-setup.service` is before `sysinit.target`. But with this change, when you run `switch-to-configuration`, `sysinit.target` is already reached. So `systemd-tmpfiles-setup.service` is started simultaneously with services that depend on it. Therefore the tmpfiles behavior they need may not have occurred yet.

Fixing this ordering seems very non-trivial.

---

As a completely separate concern, the test had these log lines, which are concerning because they make no sense to me.

```
webserver # [   10.363538] systemd[1]: Stopped target Local File Systems.
webserver # [   10.364902] systemd[1]: Stopped target All Network Interfaces (deprecated).
webserver # [   10.365877] systemd[1]: Stopped target Remote File Systems.
```

These are things that `systemd-tmpfiles-setup.service` *depends on*. The stopping relationship of `Requires=` goes *the other way*. So I have no idea why this happened.
