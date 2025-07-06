From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 12:42:10 +0000
Message-ID: <422829.rc2188239498@nixpkgs.nixlore.dev>
In-Reply-To: <422829.rc2188153546@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.rc2188153546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2188239498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
> @@ -84,11 +84,13 @@
> [...]
> +    machine.wait_for_unit("dovecot.service")
>      machine.succeed("send-testmail")
>      machine.succeed("send-lda")
>      machine.wait_until_fails('[ "$(postqueue -p)" != "Mail queue is empty" ]')
>      machine.succeed("test-imap")
>      machine.succeed("test-pop")
> +
> +    machine.log(machine.succeed("systemd-analyze security dovecot.service | grep -v ✓"))

This prints all the hardening options, and we only care if new ones appear, that are not positive yet.

The output of `systemd-analyze security` has the following format and I think the check is pretty clear once you've seen it.

```
✓ PrivateDevices=                                             Service has no access to hardware devices                                                                   
✗ ProtectHome=                                                Service has full access to home directories                                                              0.2
```
