From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-container: add support for --private-users
Date: Tue, 18 Feb 2025 07:28:41 +0000
Message-ID: <362210.c2664816181@nixpkgs.nixlore.dev>
In-Reply-To: <362210@nixpkgs.nixlore.dev>
References: <362210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362210#issuecomment-2664816181
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This break `systemd.enableStrictShellChecks = true`:

```
In /nix/store/piffcn191qyrvxkam8xisp69rma25g0l-unit-script-container_-start/bin/container_-start line 39:
  if [ "$PRIVATE_USERS" = "pick" ] || ( [ "$PRIVATE_USERS" != "identity" ] && [ "$PRIVATE_USERS" -gt 0 ] ); then
                                      ^-- SC2235 (style): Use { ..; } instead of (..) to avoid subshell overhead.

For more information:
  https://www.shellcheck.net/wiki/SC2235 -- Use { ..; } instead of (..) to av...
```
