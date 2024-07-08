From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Mon, 08 Jul 2024 00:16:37 +0000
Message-ID: <324124.c2212639327@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-2212639327
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thank you for finding out the history of the decision.

The issue is that we are
- specifying the `installCherkPhase` attributes using the `checkPhase` arguments of `buildPython*` and
- pretending that we are using `checkPhase` in the corresponding section of the Nixpkgs Manual.

It is not about choosing between `chcekPhase` and `installCheckPhase` but about informing users of the build helpers about this choice.
