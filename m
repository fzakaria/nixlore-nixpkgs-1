From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {nix,lix,stdenv}: log hook information only if NIX_DEBUG >= 1; provide means to set it
Date: Thu, 01 Aug 2024 07:26:42 +0000
Message-ID: <331383.r2211856772@nixpkgs.nixlore.dev>
In-Reply-To: <331383@nixpkgs.nixlore.dev>
References: <331383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331383#pullrequestreview-2211856772
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we use `msg` action with `level` for `@nix` (i.e. https://github.com/NixOS/nixpkgs/issues/328229#issuecomment-2237827694) and then work on supporting multiple log levels for `--print-build-logs` in Nix? E.g. implement some function `nixLogWithLevel` that maps human-readable log level names to integers for `@nix` and use that instead of `nixLogDebug`.

This looks like a reasonable compromise to me because it appears to avoid log spam **during builds** (that I think was the main concern in #328229) but we’d retain these messages in `nix log`.

```console
$ cat msglevel.nix
let
  pkgs = import ./. { };
in
pkgs.runCommand "nix-msg-level" { } ''
  nixLog "@nix { \"action\": \"msg\", \"msg\": \"hello world\", \"level\": 7 }"
  touch -- "$out"
''
$ nix build --rebuild --print-build-logs --file msglevel.nix
$ nix log ./result
@nix { "action": "msg", "msg": "hello world", "level": 7 }
```
(I’ve intentionally omitted `sourcing setup hook` logs above for brevity)

Nix seems to filter out messages with `level` ≥ 4 by default.
