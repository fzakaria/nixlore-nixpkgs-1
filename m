From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 25 Oct 2024 07:30:49 +0000
Message-ID: <336988.c2437092598@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2437092598
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This one is puzzling, because it's resolvconf itself that is creating the file (if you look at line 945) and the directory is writable.

The `/run/resolvconf/metrics` directory has `root` as group, and also isn't group- or other-writeable, and dhcpcd doesn't run as root.

But yes, the metrics issue isn't problematic for my use-cases currently, which is good for me.
