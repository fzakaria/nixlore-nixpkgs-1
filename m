From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: scipy (test timeout)
Date: Tue, 19 Nov 2024 08:37:02 +0000
Message-ID: <357169.c2485037191@nixpkgs.nixlore.dev>
In-Reply-To: <357169@nixpkgs.nixlore.dev>
References: <357169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357169#issuecomment-2485037191
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure is on [FliegendeWurst@1618806](https://github.com/FliegendeWurst/nixpkgs/commit/161880616a289b09725263aeccf6a54c54d2d66a), though there is no difference to nixpkgs master for this specific package.

If Nix doesn't take the prebuilt derivation from Hydra, then the derivation you try to build and the one defined at mainstream Nixpkgs are not the same. Try to run `nix derivation show .\#python312Packages.scipy` on your fork and on the Nixpkgs `master` and debug what is the difference. It may be that the failure stems from a difference in the way you compile one of the dependencies.

This bug tracker doesn't have the resources to help people who fork Nixpkgs. You need to be able to debug failures that only you experience on your own. Hence, I'm closing this issue. Feel free though to suggest changes to the scipy expression, that you think would benefit other users like you.
