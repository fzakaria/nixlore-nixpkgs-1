From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] programs.nextflow: init
Date: Tue, 27 May 2025 07:48:26 +0000
Message-ID: <402358.c2911521593@nixpkgs.nixlore.dev>
In-Reply-To: <402358@nixpkgs.nixlore.dev>
References: <402358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402358#issuecomment-2911521593
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 0 and 1 both allow to `overrideAttrs` so that one can pin a specific nextflow Version.

With option 0 and only installing `nextflow` within a flake.nix, one will have trouble on NixOS systems (because `/bin/bash`-problem-handling in option 0 is not coped anymore within the package itself but by using envfs). But if we had option 0 merged and someone wants to use `nextflow` only installed within a flake (env) and that person is running NixOS, then they could/would have to `services.envfs.enable = true;` in their configuration.nix.
