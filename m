From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Migrate rev -> tag batch 1
Date: Thu, 19 Jun 2025 14:54:35 +0000
Message-ID: <418147.c2988404351@nixpkgs.nixlore.dev>
In-Reply-To: <418147@nixpkgs.nixlore.dev>
References: <418147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418147#issuecomment-2988404351
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I always prefer rev over tag since a tag can be reassigned to another commit. Are you sure it's okay from security perspective?
> 
> 
> 
> Yes, let's say you create a tag that has the same value as a revision. In that case, doing
> 
> 
> 
> ```nix
> 
> rev = version;
> 
> ```
> 
> 
> 
> or 
> 
> 
> 
> ```nix
> 
> tag = version;
> 
> ```
> 
> 
> 
> Will not be different, and that is clearly an issue. This is why, people started to use:
> 
> 
> 
> ```nix
> 
> rev = "refs/tags/${version}";
> 
> ```
> 
> 
> 
> To explicitly use a tag and not a revision.
> 
> 
> 
> This is precisely why the `tag` attribute has been created. It's actually a shortcut to `ref = refs/tags/${value};`, e.g.: https://github.com/NixOS/nixpkgs/blob/dfcf351dba2200da66232112e2f0df5776424a89/pkgs/build-support/fetchgithub/default.nix#L110

thank you for explaining! but changes in this PR are `rev -> tag`, not `ref = ref/tags/ -> tag =`. I understand the convenience this changes providing, but still I think keeping rev makes more sense due to the fact that upstream can reassign tags, but not rev.
