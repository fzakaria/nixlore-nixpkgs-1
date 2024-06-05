From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Wed, 05 Jun 2024 08:47:59 +0000
Message-ID: <306616.c2149237596@nixpkgs.nixlore.dev>
In-Reply-To: <306616@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#issuecomment-2149237596
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks @doronbehar 
I did indeed test the script and plan to maintain it. Also, I intentionally didn't bump openjdk22 to the latest version. This way, once it gets merged, the update bot should create a PR.

For future reference, if anyone wants to test it locally, in the root directory of your `nixpkgs` copy run 
```
nix build .#openjdk22.updateScript --print-out-paths
```
 (or `nix-build . --attr openjdk22.updateScript --no-out-link` if you don't use flakes). 

Then you can inspect the generated update script and run it if you want.
