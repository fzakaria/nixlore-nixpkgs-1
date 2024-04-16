From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-redis-exporter: allow `AF_UNIX`
Date: Tue, 16 Apr 2024 09:02:23 +0000
Message-ID: <304205.c2058596345@nixpkgs.nixlore.dev>
In-Reply-To: <304205@nixpkgs.nixlore.dev>
References: <304205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304205#issuecomment-2058596345
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test this PR, but it is very much equivalent to my local modification. I'm confident it will work as intended 👍️

EDIT: srhb has noticed the same issue. Just adding `AF_UNIX` sould be the safe option.
~I compared this change (adding `AF_UNIX`, but also `AF_INET` and `AF_INET6`) with the postgres prometheus exporter. It only adds `AF_UNIX`, but the final service configuration also contains `AF_INET`/`AF_INET6`, making the explicit addition of `AF_INET`/`AF_INET6` optional.
I have a weak opposition to double-add `AF_INET`/`AF_INET6`. Just something I noticed.~
