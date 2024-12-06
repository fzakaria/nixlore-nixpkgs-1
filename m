From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: allow wrapped emacs to execute itself again
Date: Fri, 06 Dec 2024 08:27:13 +0000
Message-ID: <361145.c2522498180@nixpkgs.nixlore.dev>
In-Reply-To: <361145@nixpkgs.nixlore.dev>
References: <361145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361145#issuecomment-2522498180
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you are right - `restart-emacs` was actually not affected, only `(shell-command (file-name-concat invocation-directory invocation-name))` (it's what was actually tested in #145302). I've just incorrectly assumed that `restart-emacs` is also broken.

I've looked a bit into why `restart-emacs` was working. Turns out `(setenv ...)` doesn't actually change OS environment, it only mutates `process-environment` elisp var.  But `restart-emacs` doesn't use it, it just calls `execvp` in the original process env which is still pristine since after the start.
