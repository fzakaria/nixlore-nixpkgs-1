From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Applications missing darwin bundle on macOS (thus doesn't show up in Launchpad)
Date: Mon, 18 Nov 2024 09:55:12 +0000
Message-ID: <356913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356913
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

A common complaint from many macOS users is that many graphical applications in Nixpkgs are missing [bundles](https://en.wikipedia.org/wiki/Bundle_(macOS)), causing them to not display in Launchpad. This probably hinders us from tapping into a larger macOS user base from homebrew.

For applications that fail to automatically generate application bundles in the build system, we can already generate them with `desktopToDarwinBundle`. But the problem cannot easily be discovered by Linux maintainers, resulting in many packages remaining ignored.

## Possible solution

1. Add static file checking functionality to Ofborg to detect outputs with freedesktop entries but no darwin bundle. This feature can also be used in more common cases.
2. Add an install check hook to check the legality of the freedesktop desktop entry (we may be able to reuse `desktop-file-validate`), and by the way check whether the application bundle exists when macOS is the `hostPlatform`. This also helps avoid desktop entries containing invalid commands/icons.
3. Add a `nix-darwin`/`home-manager` hook to generate desktop entries when rebuilding configuration (not a bad idea? but won't benefit `nix-env`/`nix profile` users)
4. Add a plugin to some macOS component(?) to support desktop entries (is this even possible?)
5. Ping the darwin maintainers team every time we package a desktop application. Probably not a good idea.
---
 
@NixOS/darwin-core @domenkozar  
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356913
