From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 31 Jan 2025 14:37:27 +0000
Message-ID: <336988.c2627506118@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2627506118
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can describe me a bit your setup and how it fails with hardening, I can try to help.
I guess dhcpcd doesn't have the permission to change the hostname.

Anyway, the reason for this change is that dhcpcd is a demon with root privileges, network access, written in a memory unsafe language, which is quite a combination. It has a built-in security mechanism to mitigate this, but it caused some issues, so it's better to use systemd to isolate it. By default the daemon has limited permissions, which is fine for a majority of users.
