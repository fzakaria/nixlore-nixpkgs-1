From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 03 Jun 2025 12:39:29 +0000
Message-ID: <399014.c2935044231@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2935044231
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu  I think that in order to test this particular patch you could simply use nix-diff, without actually building anything since we already know the old thing works.

I don't know enough about bootstrap works here, but wouldn't the bootstrap compiler build gcc with "standard" flags followed by the new built gcc rebuilding itself with final flags? At least that's a pattern I've seen in other places.

@LordGrimmauld , ack, thanks.

@trofi , thanks, it seems that this distinction is also how the `-f` vs `-m` prefix is used.

So, I'm thinking, leave no-omit-frame-pointer as is, mark the leaf flag for x86_64+aarch64+(riscv* @ gcc15.1+) only. Any objections?
