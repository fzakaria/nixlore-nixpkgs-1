From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cupy: 13.0->13.2, patch to find libcudart-static
Date: Tue, 09 Jul 2024 16:19:57 +0000
Message-ID: <324672.c2218126122@nixpkgs.nixlore.dev>
In-Reply-To: <324672@nixpkgs.nixlore.dev>
References: <324672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324672#issuecomment-2218126122
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cupy failing to build is not surprising, as noted above, this depends on the new version of cutensor https://github.com/NixOS/nixpkgs/pull/324674. Although I notice in the gist it appears to be failing due to CUDA misconfiguration, not sure how to interpret these failures. Does
```
nix-shell -p '(import <nixpkgs> {
          inherit system;
          config.allowUnfree = true;
          config.cudaSupport = true;
          config.cudaCapabilities = [
            "7.5"
            "8.0"
            ## "8.6" ## if you need it 
          ];}).python311Packages.cupy'
```
build?

EDIT: it shouldn't but it should fail with lots of cutensor related output
