From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate `pkgs/top-level/impure.nix`
Date: Wed, 04 Sep 2024 21:52:36 +0000
Message-ID: <339635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339635
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have to tell people to jump through hoops like

```nix
pkgs = import nixpkgs { config = {}; overlays = []; system = builtins.currentSystem; };
```

as a measure of defensive programming because the convenient top-level entry-point is a footgun for beginners who happened to do the right thing and read the Nixpkgs reference manual. Unfortunately [it confronts you with ancient documentation on configuring Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/#chap-packageconfig).

We could of course dismantle the manual and tuck away the old stuff, but that wouldn't make the right thing appear more pleasant:

```nix
pkgs = import "${nixpkgs}/pkgs/top-level" { localSystem.system = builtins.currentSystem; };
```

I would like to believe that no one is putting anything in environment variables and user directories to manipulate the outcome of Nix evaluations any more.

How about we litter all impure parts with warnings for a release, and then just remove them altogether?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339635
