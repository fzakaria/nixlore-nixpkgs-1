From: "yodaldevoid" <yodaldevoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ups: run upsmon as non-root user "nutmon" by default
Date: Thu, 17 Apr 2025 17:53:16 +0000
Message-ID: <318630.c2813667704@nixpkgs.nixlore.dev>
In-Reply-To: <318630@nixpkgs.nixlore.dev>
References: <318630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318630#issuecomment-2813667704
X-GitHub-Login: yodaldevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does shutdown work with this non-root user?

Yes, `upsmon` still runs the shutdown command as root.

On startup, `upsmon` `fork`s into a child process that continues running as the provided user and the parent process that continues as `root`. The parent process just waits for a signal from the child, and when that signal is received it runs the shutdown command.
