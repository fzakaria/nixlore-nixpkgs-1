From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: harden systemd unit
Date: Sun, 29 Sep 2024 10:26:13 +0000
Message-ID: <339050.c2381300576@nixpkgs.nixlore.dev>
In-Reply-To: <339050@nixpkgs.nixlore.dev>
References: <339050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339050#issuecomment-2381300576
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

\>98% of these postrotate scripts rely on the kill syscall, that is part of the `@process` group, which is part of the `@system-service` group, which is allowed.

Some test for arbitrary paths or delete files, which is covered by CAP_DAC_OVERRIDE.
