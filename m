From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installShellFiles: add support for additional shells in `installShellCompletion`
Date: Sat, 22 Feb 2025 00:09:08 +0000
Message-ID: <384084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384084
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `installShellCompletion` command from the `installShellFiles` hook is used throughout nixpkgs to install upstream-provided completion scripts for the bash, fish, and zsh shells. While these three remain the most popular, other newer shell have been gaining popularity, with various projects adding support for generating completions for them, though in its current state, `installShellFiles` is incapable of installing them.

These alternate shells include:

- [ ] xonsh ( possesses a NixOS module )
- [ ] powershell https://github.com/NixOS/nixpkgs/pull/506501
- [ ] elvish https://github.com/NixOS/nixpkgs/pull/440440
- [x] nushell ( possesses a home-manager module ) https://github.com/NixOS/nixpkgs/pull/428168
- [ ] oils
- [ ] tcsh
- [ ] ion ( possesses a home-manager module )

All of which are currently available in nixpkgs.

Of these, I'm aware of elvish providing `$XDG_DATA_DIRS/elvish/lib` as a directory to search for external modules, though it will not currently load them automatically without explicitly doing so in `rc.elv`. There has been talk about loading external completions via the fallback completer, and an open issue for vendor completions at elves/elvish#1564.

Nushell offsets `$XDG_DATA_DIRS/nushell/vendor/autoload` as a directory to load scripts from on startup. While not specifically a completions directory, upstream seems to recommend using it as such in nushell/nushell#11337. This does have the risk of slowing down startup if too many files get autoloaded though.

I am not familiar with the other shells listed, and a cursory search didn't give me information regarding if or where they prefer vendor completions to be installed. Someone more familiar with the shells in question could help provide this information. Shells that truly don't support vendor completions could reasonably be omitted by the shell hook.

Implementation should be fairly simple, since it comes down to telling the shell hook script about the new shells, their file extensions (which are different from the shell's name in most of the shells listed, though the script currently assumes they're the same), and what directory to put the files in question. Parts could get unwieldy if too many shells get added, especially for the documentation and tests, the latter of which appears to use unique dummy strings for each case, and each new shell would require coming up with new dummy strings.

The primary drawback of this is potentially bloating one's system with various completions they'd never use. While this is unlikely to be a problem in the short-term given how few projects offer such completions, it could become one if more projects start to support them.

Worth noting is that Home-manager has made a decision in nix-community/home-manager#6441 to not ship shell completions as distinct options and requested they be provided in nixpkgs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384084
