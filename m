From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_exim:_error_while_starting_the_service:_cannot_create_direc?= =?utf-8?q?tory_=E2=80=98/var/spool/exim=E2=80=99:_Permission_denied?=
Date: Fri, 28 Feb 2025 11:32:32 +0000
Message-ID: <385522.c2690415825@nixpkgs.nixlore.dev>
In-Reply-To: <385522@nixpkgs.nixlore.dev>
References: <385522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385522#issuecomment-2690415825
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don't have anything against `PermissionsStartOnly=true`.
> 
> Isn't that option deprecated tho?

Oh, I missed that. Apparently the replacement is executable prefixes: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#Command%20lines. So we can add a `ExecStartPre=+/path/to/command with options` and it'll run with root privileges.
