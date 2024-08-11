From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanata: fix enabling kanata using `nixos-rebuild switch`
Date: Sun, 11 Aug 2024 17:06:13 +0000
Message-ID: <331534.c2282826494@nixpkgs.nixlore.dev>
In-Reply-To: <331534@nixpkgs.nixlore.dev>
References: <331534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331534#issuecomment-2282826494
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The general issue is that we cannot just restart sysinit.target because all other services have an automatic dependency on sysinit and thus everything will restart and the whole world explodes. That's why we need this synthetic restarting target.

The only general solution to this problem is probably systemd's soft reboot.
