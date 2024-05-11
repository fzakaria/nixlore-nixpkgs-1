From: "FireFragment" <FireFragment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Sat, 11 May 2024 18:30:21 +0000
Message-ID: <309662.c2105983570@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2105983570
X-GitHub-Login: FireFragment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Temporary workaround that works for me with Rust Analyzer is to use `buildFHSEnv`.

Create `shell.nix` and paste:
```nix
{ pkgs ? import <nixpkgs> {} }:

(pkgs.buildFHSEnv {
    name = "zed";
    runScript = "zed";
}).env
```
Then run `nix-shell` in the same directory.
