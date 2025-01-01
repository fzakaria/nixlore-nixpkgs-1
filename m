From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Login fails with `security.enableWrappers = false`
Date: Wed, 01 Jan 2025 06:15:19 +0000
Message-ID: <369441.c2566867683@nixpkgs.nixlore.dev>
In-Reply-To: <369441@nixpkgs.nixlore.dev>
References: <369441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369441#issuecomment-2566867683
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libpam` can be used by an unprivileged process to validate the password of a current user. A typical example is a lock screen, like `i3lock`. To do that `libpam` calls `unix_chkpwd` SUID to read `/etc/shadow`. Dropping SUID will break lockscreen unlocking.
