From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: disable hardening for embedded (kernel=none) targets
Date: Sun, 02 Feb 2025 23:01:54 +0000
Message-ID: <378825.c2629602126@nixpkgs.nixlore.dev>
In-Reply-To: <378825@nixpkgs.nixlore.dev>
References: <378825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378825#issuecomment-2629602126
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @midnightveil Thank you! I do this all the time for embedded targets, this is a net positive in usability of Nix for niche target environments

Yep, I know :)

~~I have a suspicion that it might need to be targetPlatform instead of hostPlatform (or that it might not work since the mkShell is usually a non-cross stdenv and might override the compiler)... unfortunately it rebuilds the universe since it modifies most of the target's packages which will take a while.~~ No, that's right, if we have a cross stdenv then we want hostPlatform. I've added a second commit which handles the cross-compiler case. (targetPlatform).
