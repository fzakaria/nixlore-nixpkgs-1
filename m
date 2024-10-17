From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gotenberg fails because LibreOffice tries to write temp file to /
Date: Thu, 17 Oct 2024 03:10:24 +0000
Message-ID: <349123.c2418404643@nixpkgs.nixlore.dev>
In-Reply-To: <349123@nixpkgs.nixlore.dev>
References: <349123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349123#issuecomment-2418404643
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that's currently bad with the server:

`systemctl stop gotenberg.service` has an unnecessary delay, even when the queue is empty; this makes NixOS operations slow:

```
Oct 17 03:06:22 hp2 systemd[1]: Stopping Gotenberg API server...
Oct 17 03:06:22 hp2 gotenberg[3541371]: [SYSTEM] graceful shutdown of 30s
Oct 17 03:06:22 hp2 gotenberg[3541371]: [SYSTEM] prometheus: application stopped
Oct 17 03:06:22 hp2 gotenberg[3541371]: [SYSTEM] api: application stopped
  -- 30 seconds sleep here
Oct 17 03:06:52 hp2 gotenberg[3541371]: [SYSTEM] chromium: application stopped
Oct 17 03:06:52 hp2 gotenberg[3541371]: [SYSTEM] libreoffice-api: application stopped
Oct 17 03:06:52 hp2 systemd[1]: gotenberg.service: Deactivated successfully.
```

That sleep seems to apply only to the `chromium` and `libreoffice-api` parts.

We should try to make it so that it stops without timeout if the queue is empty.

**Edit:** Filed as https://github.com/gotenberg/gotenberg/issues/1022
