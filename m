From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_exim:_error_while_starting_the_service:_cannot_create_direc?= =?utf-8?q?tory_=E2=80=98/var/spool/exim=E2=80=99:_Permission_denied?=
Date: Fri, 28 Feb 2025 09:21:23 +0000
Message-ID: <385522.c2690139355@nixpkgs.nixlore.dev>
In-Reply-To: <385522@nixpkgs.nixlore.dev>
References: <385522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385522#issuecomment-2690139355
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@waspoza](https://github.com/waspoza) I've drafted two competing solutions, which work equally well: [#385623](https://github.com/NixOS/nixpkgs/pull/385623), [#385624](https://github.com/NixOS/nixpkgs/pull/385624)
> 
> Why two? Because arguably creating the spool directory using systemd-tmpfiles is the proper way, but creating it as the Exim user's home directory seems so much neater to me. :D

What about setting PermissionsStartOnly=true instead?

What I like about preStart is that it's bound to the service lifecycle. If I want to wipe service state and start clean, the two proposed solutions break down.
