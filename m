From: "jakob1379" <jakob1379@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build/launch failure: jcm-deepfilternet (easyeffects plugin)
Date: Mon, 19 Aug 2024 08:08:44 +0000
Message-ID: <335551.c2295932804@nixpkgs.nixlore.dev>
In-Reply-To: <335551@nixpkgs.nixlore.dev>
References: <335551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335551#issuecomment-2295932804
X-GitHub-Login: jakob1379
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still have this issue on ubuntu using nix+home-manager, manually pointing to the newest version of easyeffects fixes the issue:
```nix
services.easyeffects = {
      enable = true;
      package = pkgs.fetchFromGitHub {
      owner = "wwmm";
      repo = "easyeffects";
      rev = "v7.1.8";
      hash = "sha256-eDjtmr100WOCd0k0p3rUEtu6O9LlSGs43oaIXT07ikI=";
    };
```
