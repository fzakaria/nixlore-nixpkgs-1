From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rns: fix script shebang to use python-env
Date: Sun, 25 Aug 2024 17:19:32 +0000
Message-ID: <337285.c2308930544@nixpkgs.nixlore.dev>
In-Reply-To: <337285@nixpkgs.nixlore.dev>
References: <337285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337285#issuecomment-2308930544
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks correct now. Instead of a brittle line number reference, please make a `.patch` file that replaces the relevant shebang with `#!@python@`, and then use [`replaceVars`](https://github.com/NixOS/nixpkgs/blob/669ce8b640c2ac856f714897aaffc5feb614ad57/pkgs/build-support/replace-vars/default.nix) to put it in `patches`:

```nix
  patches = [
    (replaceVars ./fix-generated-shebang.patch {
      python3 = lib.getExe (python3.withPackages …);
    })
  ];
```
