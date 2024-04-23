From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Tue, 23 Apr 2024 19:39:42 +0000
Message-ID: <306341.c2073287730@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2073287730
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The hash is leaking into the api version. Trying to track this down.
> 
> ```
> AssertionError: /api/forgejo/v1/version should not return 'development' but should contain a gitea compatibility version string. Got '73c190a+gitea-1.22.0' instead.
> ```

Not sure why the hash is leaking, but the test error is caused by the test at https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/forgejo.nix#L144 checking for the string `-gitea-` instead of `+gitea-`, as they've changed the compatibility version string format. Fixing this causes it to fail at a later test.

Also, the code at https://github.com/adamcstephens/nixpkgs/blob/65ef3b6d65bb97450fd2cabef1335bbd3daffa06/pkgs/by-name/fo/forgejo/package.nix#L50-L65 should be able to be deleted. As noted in the comment, it's now included in the Makefile for this version, though `leaveDotGit` may need to be kept enabled, as the Makefile relies on being able to use git to get the version if it can't find it via another method.
