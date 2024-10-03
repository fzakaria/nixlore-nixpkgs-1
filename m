From: "sushi-shi" <sushi-shi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_haskellPackages.xmonad-contrib_0.18.0_?= =?utf-8?q?=E2=86=92_0.18.1?=
Date: Thu, 03 Oct 2024 18:12:29 +0000
Message-ID: <340712.c2392029377@nixpkgs.nixlore.dev>
In-Reply-To: <340712@nixpkgs.nixlore.dev>
References: <340712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340712#issuecomment-2392029377
X-GitHub-Login: sushi-shi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@u2x1 this did the trick for me:
```
       services.xserver.windowManager.xmonad.haskellPackages = pkgs.haskell.packages.ghc98.override {
         overrides = self: super: {
           xmonad-contrib = self.callHackageDirect {
              pkg = "xmonad-contrib";
              ver = "0.18.1";
              sha256 = "sha256-3N85ThXu3dhjWNAKNXtJ8rV04n6R+/rGeq5C7fMOefY=";
           } {};
         };
       };
```
