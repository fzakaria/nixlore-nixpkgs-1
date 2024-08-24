From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Sat, 24 Aug 2024 02:18:05 +0000
Message-ID: <332612.rc1729662772@nixpkgs.nixlore.dev>
In-Reply-To: <332612.rc1716009070@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev> <332612.rc1716009070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#discussion_r1729662772
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix b/pkgs/by-name/in/installShellFiles/tests/install-bin-output.nix

> I mean if we merely move the tests around, what is the goal of this PR? 

This PR, first and foremost, creates a new function, `installBin`, to install files into `outputBin`.

Second, given that per RFC 140 the old hierarchy becomes legacy/obsolete and a more self-contained approach is encouraged, this PR moves the tests to the same directory tree that the package itself belongs.

Third, `packagesFromDirectoryRecursive` is perfect for this job of creating tests: instead of throwing them in a same text file, it is way cleaner to put them in the same directory.
