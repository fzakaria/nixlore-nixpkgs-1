From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpid: Disable network access
Date: Sun, 21 Jan 2024 08:36:18 +0000
Message-ID: <281529.c1902555091@nixpkgs.nixlore.dev>
In-Reply-To: <281529@nixpkgs.nixlore.dev>
References: <281529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281529#issuecomment-1902555091
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that in that case, I would have to study the scope of how acpid interacts with the rest of the system. For instance, even with this simple chrony configuration
```
        ProtectKernelTunables = true;
```
could not be said to be the case for acpid, because I am not able to fully confirm that acpid won't need to optimize the kernel variables under the hood.

Instead, I could more effectively harden across the services by checking if they need network access or not. I could open a PR just to disable network for thinkfan, udisks2, tlp, upower, and so on.

References:
1. https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html
