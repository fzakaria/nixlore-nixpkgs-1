From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sysinit-reactivation.target takes ages on `nixos rebuild`
Date: Thu, 22 Aug 2024 10:11:29 +0000
Message-ID: <313696.c2304287775@nixpkgs.nixlore.dev>
In-Reply-To: <313696@nixpkgs.nixlore.dev>
References: <313696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313696#issuecomment-2304287775
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found that for me, it was timing out waiting for credentials.

Just to clarify something, `systemctl start` *always* spawns a `systemd-tty-ask-password-agent`. It's there *just in case* something requests a password in order for the unit you're starting to be reached.

Anyway, yea, it sounds like the issue here is just that some unit is being started and timing out, e.g. because it failed during boot due to a missing device like @jamesandariese found.
