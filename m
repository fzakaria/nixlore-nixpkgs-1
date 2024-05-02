From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: 2.9.3 -> 2.9.4
Date: Thu, 02 May 2024 18:52:09 +0000
Message-ID: <308589.r2036616467@nixpkgs.nixlore.dev>
In-Reply-To: <308589@nixpkgs.nixlore.dev>
References: <308589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308589#pullrequestreview-2036616467
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm.
I see this thing tries to do some dynamic pg stuff that doesn't really work on nix 

```❯ ./result/bin/coder server
Coder v2.9.3+a0cf836 - Your Self-Hosted Remote Development Platform
Started HTTP listener at http://127.0.0.1:3000
Using built-in PostgreSQL (/home/marcus/.config/coderv2/postgres)
Encountered an error running "coder server"
Usage: coder server [flags]
Error: Failed to start built-in PostgreSQL. Optionally, specify an external deployment with `--postgres-url`: unable to init database using '/home/marcus/.config/coderv2/postgres/bin/bin/initdb -A password -U coder -D /home/marcus/.config/coderv2/postgres/data --pwfile=/home/marcus/.config/coderv2/postgres/runtime/pwfile': exit status 127
Could not start dynamically linked executable: /home/marcus/.config/coderv2/postgres/bin/bin/initdb
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```
but that's the case for the previous version as well.

Reviewed-by: marcusramberg <marcusramberg@users.noreply.github.com>
