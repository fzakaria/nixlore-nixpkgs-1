From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: install completions for all shells
Date: Sat, 05 Oct 2024 21:44:13 +0000
Message-ID: <346715.c2395205336@nixpkgs.nixlore.dev>
In-Reply-To: <346715@nixpkgs.nixlore.dev>
References: <346715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346715#issuecomment-2395205336
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me this breaks cross compilation `nix build .#pkgsCross.aarch64-multiplatform.azure-cli -L` in new and interesting ways: generating the autocompletions recursively spawns `default-builder.sh` processes until OOM. This is after applying a workaround described in https://github.com/NixOS/nixpkgs/issues/338231 to even get to that point so I'm not sure if this is important at the moment. Maybe consider guarding the completions behind `lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform)` or similar.
