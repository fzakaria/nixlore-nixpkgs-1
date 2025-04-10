From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subfont: init at 7.2.1
Date: Thu, 10 Apr 2025 02:01:35 +0000
Message-ID: <397543.c2791360496@nixpkgs.nixlore.dev>
In-Reply-To: <397543@nixpkgs.nixlore.dev>
References: <397543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397543#issuecomment-2791360496
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package-lock.json file is too large.

Unfortunately there is no package-lock.json included in the upstream repository.
I saw quite a few other packages also include their package-lock.json. A few of them having even larger lock files than subfont with its 12,562 lines. For example [dim](https://github.com/NixOS/nixpkgs/tree/72279b768779d1947b172d4b177af8bfe512305c/pkgs/by-name/di/dim) has a package-lock.json with 19,412 lines and [yo](https://github.com/NixOS/nixpkgs/tree/72279b768779d1947b172d4b177af8bfe512305c/pkgs/by-name/yo/yo) has 18,492 lines.

Also, the Nixpkgs Reference Manual states that it is sometimes okay to commit the lock file (although of course not ideal). 
> If you have a problem with a particular tool, then it’s best to try another tool, even if this means you will have to recreate a lock file and commit it to nixpkgs.

(https://nixos.org/manual/nixpkgs/stable/#language-javascript)

I'd argue the lock file being non-existent upstream is a problem in this regard.

What do you suggest instead? The lock file is required for a reproducible build and I don't know of any way to reduce its size.
