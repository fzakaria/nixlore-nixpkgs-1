From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobuoy: 0.56.14 -> 0.57.1
Date: Sun, 10 Dec 2023 09:54:31 +0000
Message-ID: <272983.c1848914198@nixpkgs.nixlore.dev>
In-Reply-To: <272983@nixpkgs.nixlore.dev>
References: <272983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272983#issuecomment-1848914198
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > version control information just don't belong into binaries.
> 
> I don't think I follow the reasoning here, but from end user standpoint it's valuable information to know which commit the binary came from and it's rather common practice to have it in many Go builds.

The point I wanted to make is that when your binary is bit-by-bit reproducible, there is not much value in embedding a commit in addition to a version, it rather harms reproduciblility. For example, if you update the README of a project, the commit advances, but the binary stays exactly the same. For the user of the binary, it shouldn't matter whether it was built before or after changes to the README. However, if you embed the commit, the binary will change with every commit, no matter if that commit was meaningful to the binary or not. And that's a problem, for content-addressed nix and alike. But that's rather a general discussion and not really related to sonobuoy... ;)
 
 I've created https://github.com/NixOS/nixpkgs/pull/273307, which adds an update script to automate the rev update.
