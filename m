From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xonsh: fix wrapper, 0.17.0 -> 0.18.2
Date: Sat, 10 Aug 2024 03:10:01 +0000
Message-ID: <325813.c2278956071@nixpkgs.nixlore.dev>
In-Reply-To: <325813@nixpkgs.nixlore.dev>
References: <325813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325813#issuecomment-2278956071
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I have a question about the new wrapper: how do you make a dev shell that has a custom Python environment that also works when you run `xonsh` inside the dev shell, _and_ the dev shell lets you import xonsh?

Good question. I didn't think of this use case, but adding the unwrapped xonsh to a python env actually works, because creating a python env effectively wraps it.
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  pythonEnv = pkgs.python3.withPackages (ps: with ps; [
    requests
    xonsh
  ]);
in

pkgs.mkShell {
  packages = [ pythonEnv ];
}
```
This is exactly how the wrapper works, except the wrapper is a proper shell package and only exposes xonsh itself. I've updated the description of changes.
