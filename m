From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Mon, 30 Dec 2024 18:38:09 +0000
Message-ID: <369441.c2565802143@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2565802143
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's expected because these wrappers are SUID wrappers. SUID stuff in other distros would be stored in /sbin but as NixOS is not a FHS distro this wrapping scheme is required.

That's why running sudo from /run/current-system/sw/bin for example doesn't work.
