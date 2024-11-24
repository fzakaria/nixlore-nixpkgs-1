From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildDotnetPackage` should set `strictDeps` by default
Date: Sun, 24 Nov 2024 22:11:14 +0000
Message-ID: <358824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358824
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it tree-wide is an eventual goal (#178468), and as noted in #354949, several other languages' helpers are already setting it.

I attempted to do it myself, but while I believe I had it working, it couldn't be overridden by a package. When moving it to the list of params [here](https://github.com/NixOS/nixpkgs/blob/dd7b1eb241fbf8e394fb2ff7146ecf3db41c2fd0/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L57-L58) it stopped having any effect.
During my testing, I noted at least 3 packages which failed to build with `strictDeps = true`:
- `dafny`, which is probably due to #358804;
- `github-runner`, which is probably due to #358808; and
- `tagger` which I'm confused by. (Maybe `rec`? I haven't looked into it.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/358824
