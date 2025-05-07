From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webdataset: disable tests that require network on Darwin
Date: Wed, 07 May 2025 20:27:11 +0000
Message-ID: <405015.c2860248131@nixpkgs.nixlore.dev>
In-Reply-To: <405015@nixpkgs.nixlore.dev>
References: <405015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405015#issuecomment-2860248131
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try adding `__darwinAllowLocalNetworking = true` instead?

I had tried that and I just tried it again. That, and disabling the sandbox, let the tests all pass but then the build hangs after testing is done. (!) 

These tests are loading data from external sources, not local ones.

Still, I updated the PR description and commit to match.
