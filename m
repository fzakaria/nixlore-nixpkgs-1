From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Wed, 09 Oct 2024 16:46:36 +0000
Message-ID: <347222.rc1793847310@nixpkgs.nixlore.dev>
In-Reply-To: <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev> <347222.patch.f946c505ed28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#discussion_r1793847310
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/surfer-dont-check-update.patch b/pkgs/by-name/ze/zen-browser-unwrapped/surfer-dont-check-update.patch
> @@ -0,0 +1,19 @@
> [...]
> + import { registerCommand } from './middleware/register-command'
> + import { log } from './log'
> +
> +@@ -83,7 +82,6 @@ async function middleware(command: commander.Command) {
> +   // If the program is verbose, store that fact within the logger
> +   log.isDebug = program.opts().verbose
> +
> +-  await updateCheck()

could only the `await updateCheck()` call be removed? Or does typescript complain about the unused import :p

modfying imports could increase maintenance burden
