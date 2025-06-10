From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib: new trivial builder that can compose packages and allow files?
Date: Tue, 10 Jun 2025 01:40:50 +0000
Message-ID: <415462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415462
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's some random fast context:
1. `nix` new cli prefers to build single output attributes
2. I want to streamline CI and just build a singular bundle output.
3. I want to include my `inputs.self.devShells.default.${system}.inputDerivations` into that bundle

While I am able to build that `inputDerivation` leaf attr value, it does not work when used with `buildEnv`, `symlinkJoin` or `linkFarm`.

As far as I can tell, they all very explicitly require the paths to be directories.

Is there another trivial builder that I'm looking for? Or maybe a reason why there isn't one?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415462
