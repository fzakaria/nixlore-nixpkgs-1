From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Knot-dns backup gives error: (unknown system error)
Date: Wed, 10 Jul 2024 11:04:34 +0000
Message-ID: <325996.c2220217616@nixpkgs.nixlore.dev>
In-Reply-To: <325996@nixpkgs.nixlore.dev>
References: <325996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325996#issuecomment-2220217616
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, systemd hardening probably.  The NixOS unit specifies `ProtectSystem = "strict";` 🤦🏽   (see `man systemd.exec.5`)

My _personal_ opinion is that we have permissions for this, but some people just prefer to restrict everything and only add exceptions once issues are encountered.
