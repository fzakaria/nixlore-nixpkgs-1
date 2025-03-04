From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_xiccd_0.3.0_=E2=86=92_0.4.1?=
Date: Tue, 04 Mar 2025 20:38:40 +0000
Message-ID: <387095.c2698850899@nixpkgs.nixlore.dev>
In-Reply-To: <387095@nixpkgs.nixlore.dev>
References: <387095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387095#issuecomment-2698850899
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NB: the following override seems to probably maybe get most of the way there:

```nix
  pkgs.xiccd.overrideAttrs (old: rec {
    version = "0.4.1";
    src = pkgs.fetchFromGitHub {
      owner = "agalakhov";
      repo = "xiccd";
      tag = "v${version}";
      hash = "sha256-Ch+yhlsPZ08XsN9teEFs4Gn2srI1QY5grd+NgN7YBOs=";
      leaveDotGit = true;
    };
    nativeBuildInputs = (old.nativeBuildInputs or []) ++ [
      pkgs.git
    ];
    postPatch = (old.postPatch or "") + ''

      sed -i 's/^AUTOMAKE_OPTIONS = /AUTOMAKE_OPTIONS = foreign /' Makefile.am
    '';
  })
```
