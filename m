From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "nixos/dovecot: improve and harden systemd unit"
Date: Sun, 06 Jul 2025 10:21:01 +0000
Message-ID: <422829.rc2188153546@nixpkgs.nixlore.dev>
In-Reply-To: <422829.patch.6403717045e1@nixpkgs.nixlore.dev>
References: <422829@nixpkgs.nixlore.dev> <422829.patch.6403717045e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422829#discussion_r2188153546
X-GitHub-Login: pwaller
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

I'm a little confused by this test: with `grep -v ✓` it's checking there are no ticks in the output? Should it be checking for no crosses? If it is correct as-is, I think it deserves a comment documenting the author's intent.
