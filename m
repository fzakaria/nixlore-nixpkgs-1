From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Mon, 16 Jun 2025 12:15:07 +0000
Message-ID: <416719.c2976427139@nixpkgs.nixlore.dev>
In-Reply-To: <416719@nixpkgs.nixlore.dev>
References: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719#issuecomment-2976427139
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For larger files, we do have a sneaky option we could use if we wanted: instead of only mapping files or directories to groups of people, map spans of those files also.

I'm currently looking into getting `meta.position` (and along with that `meta.maintainersPosition`, `meta.teamsPosition` and the related lookups in the `eval/compare/maintainers.nix`) to be more reliable.. and I have a feeling we're just going to open another can of worms, if we tried to get this right in multi-package files as well.

But maybe it's possible. I don't have experience with `nix-doc`, yet. First, those positions would need to more reliably point at the right file, then we could look at whether we can get line ranges out of it as well.
