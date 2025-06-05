From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Thu, 05 Jun 2025 03:58:52 +0000
Message-ID: <413785.c2942659613@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#issuecomment-2942659613
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> at a glance here (limited time for me atm in finals) it looks like you additionally added vscode configuration for code-cursor? so now programs.vscode.settings could point to code-cursor, if the package is set to pkgs.code-cursor?

I don't know. I [couldn't find](https://search.nixos.org/options?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=programs.vscode.settings) the **programs.vscode.settings** you're talking about. If you mean the **patchVSCodePath** flag, it's because Cursor, unlike VSCode, has no wrapper script, so there's nothing to patch, and without it, the build fails. Maybe it could work if we added a new wrapper script, but I really don't understand what it's for and how to test it, so I didn't touch it - the previous Cursor package didn't have it.
