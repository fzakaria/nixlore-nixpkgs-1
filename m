From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't expose all functions in the top-level `lib`, prefer sub-libraries
Date: Tue, 07 Nov 2023 17:27:54 +0000
Message-ID: <266103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266103
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib` is a bit messy right now, where some functions are available in `lib.*`, but some need to be accessed as `lib.<sublibrary>.*`.

Traditionally all functions were available under `lib.*`, but in recent years we've seen that it doesn't work that well. An example is how `lib.hasPrefix` works on strings, it's aliased to `lib.strings.hasPrefix`. But it also makes sense to have such functionality for lists and paths, we should be able to re-use the same name. This is now done:
- https://github.com/NixOS/nixpkgs/pull/243511
- https://github.com/NixOS/nixpkgs/pull/237610

But `lib.hasPrefix` still needs to point to `lib.strings.hasPrefix` for backwards compat, and this previously caused problems when accidentally using `lib.hasPrefix` for paths:
- https://github.com/NixOS/nixpkgs/pull/221204

Furthermore, `lib` is tending towards the style more emphasised since
- https://github.com/NixOS/nixpkgs/pull/101139
```nix
{ lib }:
let
  inherit (lib.lists)
    length;

  inherit (lib.strings)
    hasPrefix;
in
...
```
which makes sublibraries not much harder to use (no need to always use `lists.length`).

We should establish a standard for sublibraries and make sure it's consistent.

Related issues/comments:
- https://github.com/NixOS/nixpkgs/pull/263969
- https://github.com/NixOS/nixpkgs/pull/261676#discussion_r1378009124

Ping @roberth @h7x4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/266103
