From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 18.1.0 -> 18.2.0
Date: Tue, 16 Apr 2024 05:42:29 +0000
Message-ID: <304292.c2058271765@nixpkgs.nixlore.dev>
In-Reply-To: <304292@nixpkgs.nixlore.dev>
References: <304292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304292#issuecomment-2058271765
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this release fixes some annoying breaking change with nu shell I put this overlay in my flake setup until this is is live and it works great.
Just in case anybody else wants to use this, here you go:
```nix
    atuin = prev.atuin.overrideAttrs (oldAttrs: rec {
      version = "18.2.0";
      
      src = prev.fetchFromGitHub {
        owner = "atuinsh";
        repo = "atuin";
        rev = "v${version}";
        hash = "sha256-TTQ2XLqng7TMLnRsLDb/50yyHYuMSPZJ4H+7CEFWQQ0=";
      };

      cargoDeps = oldAttrs.cargoDeps.overrideAttrs (prev.lib.const {
        name = "atuin-${version}-vendor.tar.gz";
        inherit src;
        outputHash = "sha256-KMH19Op7uyb3Z/cjT6bdmO+JEp1o2n6rWRNYmn1+0hE=";
      });

      checkFlags = [
        # tries to make a network access
        "--skip=registration"
        # No such file or directory (os error 2)
        "--skip=sync"
        # PermissionDenied (Operation not permitted)
        "--skip=change_password"
        "--skip=multi_user_test"
        # Tries to touch files
        "--skip=build_aliases"
      ];
    });
```
