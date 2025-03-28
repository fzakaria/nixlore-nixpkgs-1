From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.nanobind: disable check phase by default
Date: Fri, 28 Mar 2025 14:15:10 +0000
Message-ID: <393250.c2761493383@nixpkgs.nixlore.dev>
In-Reply-To: <393250@nixpkgs.nixlore.dev>
References: <393250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393250#issuecomment-2761493383
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @phiadaarr Yes, you will have to run `nix-build -A python3Packages.nanobind.passthru.tests.pytest` to enable the check phase.
> 
> This pr is meant to reduce the dependencies for packages that use nanobind as a build system. It will avoid, for instance, to build `tensorflow` which is part of nanobind `nativeCheckInputs`.

Small precision: You can omit the `passthru` and build all the test (which amounts to be the same here) in your command: `nix-build -A python3Packages.nanobind.tests`
