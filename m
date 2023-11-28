From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Split `lib` files and documentation by components: core, `systems`, module system
Date: Tue, 28 Nov 2023 15:18:34 +0000
Message-ID: <270666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270666
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue

It's unclear which things belong together in `lib`, and which groups of people maintain what.
Documentation is of varying quality and structure.

### Proposal

Move files such that the following directories contain the following sublibraries:

- `lib/core/`: `attrsets`, `lists`, `strings`, etc.
- `lib/module-system/` `options`, `modules`, `types`
- `lib/systems/`: `systems`

Maybe `generators` is also organizationally separate?

### Notify maintainers

Based on CODEOWNERS (which would be simplified by this proposal)

/lib                        @infinisil
/lib/systems                @alyssais @ericson2314 @amjoseph-nixpkgs
/lib/generators.nix         @infinisil @Profpatsch
/lib/cli.nix                @infinisil @Profpatsch
/lib/debug.nix              @infinisil @Profpatsch
/lib/asserts.nix            @infinisil @Profpatsch
/lib/path.*                 @infinisil @fricklerhandwerk
/lib/fileset                @infinisil
/doc/functions/fileset.section.md @infinisil

Can't believe I haven't ever added myself to the module system code owners.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270666
