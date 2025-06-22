From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.pyliblo: switch to pyliblo3 fork
Date: Sun, 22 Jun 2025 18:44:59 +0000
Message-ID: <418925.rc2160428694@nixpkgs.nixlore.dev>
In-Reply-To: <418925.rc2160420339@nixpkgs.nixlore.dev>
References: <418925@nixpkgs.nixlore.dev> <418925.rc2160420339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418925#discussion_r2160428694
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyliblo3/default.nix b/pkgs/development/python-modules/pyliblo3/default.nix

Adding `pythonImportsCheck` works as expected (`pyliblo3` succeds, something like `fakepylib` fails) but I'm doubting what needs to go in `nativeCheckInputs` because I can't see any test dependencies or even tests being run in the build. Checking github actions reveals the test is just running python on the one file https://github.com/gesellkammer/pyliblo3/blob/484aa4b9dcbc15836796a724403d92f142a714de/.github/workflows/test.yml#L37 I suppose a custom checkPhase is needed to run this test?
