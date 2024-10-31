From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq2: init at 2.1.2
Date: Thu, 31 Oct 2024 06:59:53 +0000
Message-ID: <347160.c2449162923@nixpkgs.nixlore.dev>
In-Reply-To: <347160@nixpkgs.nixlore.dev>
References: <347160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347160#issuecomment-2449162923
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks eval: https://gist.github.com/GrahamcOfBorg/27b0818059e4d2c7731cd6800abdd142
```
   error: undefined variable 'jdk22'

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/top-level/all-packages.nix:3295:15:

         3294|   bisq2 = callPackage ../by-name/bi/bisq/package.nix {
         3295|     openjdk = jdk22.override { enableJavaFX = true; };
             |               ^
         3296|   };
```
please revert or fix.
