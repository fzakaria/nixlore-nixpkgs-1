From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages/aliases: init
Date: Wed, 20 Mar 2024 03:18:46 +0000
Message-ID: <297218.c2008603551@nixpkgs.nixlore.dev>
In-Reply-To: <297218@nixpkgs.nixlore.dev>
References: <297218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297218#issuecomment-2008603551
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not opposed to this PR outright, but I would prefer if we could just skip the whole aliasing mess and just do a few PRs to handle the migration without introducing a framework for obsolete aliases in `cudaPackages`. I envision that we could write one PR introducing `autoAddDriverRunpathHook` and adding a one-off deprecation warning to `autoAddOpenGLRunpathHook`. Follow up PRs could then migrate each package that currently uses `autoAddOpenGLRunpathHook`. Finally we could remove `autoAddOpenGLRunpathHook` from `cudaPackages`.

Concerns with introducing a framework for aliasing in `cudaPackages`: 
* It will make us lazy and reduce pressure to complete the migration to `autoAddDriverRunpathHook`. 
* While in the midst of completing this migration, someone may come upon `aliases.nix` and start adding other things to it, extending the lifespan of scaffolding that ought to be temporary.
* Support for aliasing introduces complexity to `cudaPackages` for users and maintainers. Introducing a dependency on a new binary `config` flag doubles the total number configuration settings that we must support.
