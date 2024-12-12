From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.{jax,jaxlib}: 0.4.28 -> 0.4.38; use jaxlib-bin by default
Date: Thu, 12 Dec 2024 05:44:49 +0000
Message-ID: <363130.c2537867021@nixpkgs.nixlore.dev>
In-Reply-To: <363130@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130#issuecomment-2537867021
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to "build" jaxlib with cudaSupport enabled gives:

Looks like we can just remove it from `pythonImportsChecks` then. I forget why we had it there in the first place... perhaps that's worth figuring out

EDIT: bingo 
https://github.com/NixOS/nixpkgs/blob/c630658157bbbef4619c2119859b9ca27cfd3c1e/pkgs/development/python-modules/jaxlib/default.nix#L484

I think we can safely get rid of it now
