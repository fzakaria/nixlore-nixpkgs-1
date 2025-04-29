From: "lluchs" <lluchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: "Freezing execution" when upgrading
Date: Tue, 29 Apr 2025 10:22:51 +0000
Message-ID: <375376.c2838241806@nixpkgs.nixlore.dev>
In-Reply-To: <375376@nixpkgs.nixlore.dev>
References: <375376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375376#issuecomment-2838241806
X-GitHub-Login: lluchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update.

The way I'm reading the code in manager.c, if we see the error message `Failed to fork off sandboxing environment for executing generators`, no generators managed to run at all, since systemd did not fork. If `safe_fork()` succeeds, the child will run the `if (r == 0)` branch which always calls `_exit()`, and the parent will have some r > 0. So if the generators run, we cannot make it to that error message.

Am I missing something?
