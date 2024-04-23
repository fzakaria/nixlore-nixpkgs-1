From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: JReleaser
Date: Tue, 23 Apr 2024 15:52:42 +0000
Message-ID: <303400.c2072799577@nixpkgs.nixlore.dev>
In-Reply-To: <303400@nixpkgs.nixlore.dev>
References: <303400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303400#issuecomment-2072799577
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generic ZIP artifact does not contain .git either. A normal clone with the usual helpers *without* `leaveDotGit` is reproducible too (as that is how git works), but then the revision and build dates are wrong.
The nix package also verifies the hash of the downloaded jar file, so I don't think the additional files are of any real consequence. If anything changes in the jar file the nix package will fail to build.

Packaging from source is not required for Nix (but it is nicer), and my PR currently packages [your release jar file](https://github.com/NixOS/nixpkgs/pull/301914/files#diff-69cc12428101529c45a0f197fbe8007dd0cdaa86e38860c2e8c46ab0f8ea6f24R7). That PR should be merge-able, quite a few java packages only package release jar files. As you don't seem to have a nice other idea for building it from source either, I guess that approach is our best bet at the moment.
