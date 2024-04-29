From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] playwright: package with buildNpmPackage
Date: Mon, 29 Apr 2024 10:56:44 +0000
Message-ID: <302759.c2082421429@nixpkgs.nixlore.dev>
In-Reply-To: <302759@nixpkgs.nixlore.dev>
References: <302759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302759#issuecomment-2082421429
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking the code further to see if I can do something here... But I found an issue, `${pkgs.chromium}/bin/chromium` is basically linked towards the `$out/chromium-$CHROMIUM_REVISION/chrome-linux/chrome`. This is not gonna work, since playwright is using baked in version and playwright is written for the baked in version of browsers and not the one in nixpkgs. At best this will produce some discrepancies at times between official installation of playwright and nix package while using playwright.
