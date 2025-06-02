From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Mon, 02 Jun 2025 07:23:17 +0000
Message-ID: <413097.c2929187216@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#issuecomment-2929187216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great, thanks for working on this!

If we want to run this in ci, it should be somewhere in `ci/`. The fact that you had to ping us manually is one reason ;). The other one is that by putting this in there, we can potentially do sparse checkouts for `ci/` (which we currently do for the `reviewers.yml` workflow).

Since this will run based on the changed files, it should be part of `ci/eval/compare` - where we also determine the package maintainers. The list of changed files is already available in there.

To be able to integrate in the current workflow nicely, the scripting part should run *in* the nix sandbox. If we need it at all, can this be pure nix?

Edit: I think the script is mostly a wrapper anyway, we should be able to just use the nix file and put that into `ci/eval/compare`?
