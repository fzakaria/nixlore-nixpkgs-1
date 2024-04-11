From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "NixOS Integration Tests: Enable again for darwin"
Date: Thu, 11 Apr 2024 10:33:04 +0000
Message-ID: <303187.c2049396501@nixpkgs.nixlore.dev>
In-Reply-To: <303187@nixpkgs.nixlore.dev>
References: <303187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303187#issuecomment-2049396501
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do however not understand how the concatenation of the lists linux ++ darwin breaks evaluation. Thank you @lilyinstarlight for suggesting to use `references`, but i don't understand how to use this (the comment above also do not help me understand what this is supposed to do and where to place it). Can you please give me an example? Also, what do you mean with "remove this conditional" - i never added a conditional?

The conditional is the lines I posted (`pkgs/build-support/trivial-builders/test/default.nix` lines 23-27) and is the broken code your change triggered (and those 4 lines should just be changed to one `inherit references;` line). Technically adding it to platforms just uncovered an existing bug elsewhere in nixpkgs, rather than your PR inherently being the problem, but updating those lines fixes eval with your PR

I just woke up and am on mobile, but I'll send a diff when I'm at a computer in a few hours to more clearly illustrate
