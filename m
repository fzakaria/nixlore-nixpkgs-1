From: "dani0854" <dani0854@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clever-tools: init at 3.7.0
Date: Sun, 16 Jun 2024 16:32:43 +0000
Message-ID: <319818.rc1641915818@nixpkgs.nixlore.dev>
In-Reply-To: <319818.rc1641594299@nixpkgs.nixlore.dev>
References: <319818@nixpkgs.nixlore.dev> <319818.rc1641594299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319818#discussion_r1641915818
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix

I don't know what would be the best practice here.

According to the documentation, during install, it uses `npm pack --json --dry-run` to decide which files to wrap. Which relies on `package.json` `bin` section.

Also, since you use `clever` executable to generate completions in `postInstall`, those scripts probably aren't needed at all.

I can think of 2 ways to remove them, either patch `pakage.json` before install, or remove wrappers in `postInstall` like you did.

The latter seems to be a much simpler solution, so I personally think it's the best solution for a simple package.

But other reviewers may have a different opinion.
