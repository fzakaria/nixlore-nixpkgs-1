From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: remove Exec=<absolute path> in desktop entries
Date: Wed, 01 May 2024 17:10:44 +0000
Message-ID: <308324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308324
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most upstream provided or auto generated desktop entries uses `Exec=foo` instead of `Exec=$out/bin/foo`. But when manually modifying or creating desktop entries, `Exec` is often set to an absolute path, like `$out/bin/foo`, which seems reasonable.

However, applications that are set to be launched when login, by xdg autostart, will have their desktop entries moved to `~/.config/autostart`. This will cause a problem: when users remove the package from their configuration, they will be surprised to find that the desktop file will still run the next time they log in, because the `Exec` in it remains valid, unless they manually remove the desktop entry or perform garbage collection.

Another problem that can arise with `Exec=$out/bin/foo` is that when people use `symlinkJoin` to wrap a package, they have to rewrite a desktop file, as the old one still points to the unwrapped binary.

I would like to open an issue here to first discuss whether we should set `Exec=foo` instead of `Exec=$out/bin/foo`. If this is the case, I'll rename it to `Tracking: ...`.

Thanks @VergeDX for reporting the issue and @OPNA2608 for pointing out the case, and @getchoo for giving me the inspiration in https://github.com/NixOS/nixpkgs/pull/308113#discussion_r1585819842 😄 

ping @jtojnar for opinions

-----
Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308324
