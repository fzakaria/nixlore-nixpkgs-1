From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: Add option for password unlock retries + fix annoying issue
Date: Thu, 15 May 2025 05:29:01 +0000
Message-ID: <407078.c2882502237@nixpkgs.nixlore.dev>
In-Reply-To: <407078@nixpkgs.nixlore.dev>
References: <407078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407078#issuecomment-2882502237
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I'm conflicted. On the one hand, scripted initrd *does* allow infinite tries by default, and we usually try to do what scripted initrd did. On the other hand, we usually try to leave systemd's defaults in place and let the user explicitly configure any difference.

Personally, I value the latter more than the former. I think letting systemd handle its own default behavior is best, especially since it's easily configurable by the user with `crypttabExtraOpts` in this case. As for whether I actually like systemd's default behavior in this case, I think I do, because being sent to emergency mode when things aren't working is generally quite useful, and you can get out of it and retry the boot anyway pretty easily.
