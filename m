From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] cc-wrapper: add support for `strictflexarrays1` & `strictflexarrays3` hardening flags
Date: Fri, 23 May 2025 18:21:36 +0000
Message-ID: <400408.c2905408774@nixpkgs.nixlore.dev>
In-Reply-To: <400408@nixpkgs.nixlore.dev>
References: <400408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400408#issuecomment-2905408774
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re the test failures - you should find that all the failing tests are marked `broken` or won't evaluate for all platforms.

Trying to recall the exact expression I used for this, think it's something along the lines of:

`nix-build -E 'let pkgs = (import ./. {}); in pkgs.lib.filterAttrs (k: v: (builtins.tryEval v).success && v ? drvPath && (builtins.tryEval v.drvPath).success) pkgs.tests.hardeningFlags'`
