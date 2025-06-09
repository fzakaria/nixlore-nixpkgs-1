From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.publicsuffixlist: 1.0.2.20250606 -> 1.0.2.20250608
Date: Mon, 09 Jun 2025 16:37:52 +0000
Message-ID: <415226.c2956317446@nixpkgs.nixlore.dev>
In-Reply-To: <415226@nixpkgs.nixlore.dev>
References: <415226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415226#issuecomment-2956317446
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think some tests for pretalx is flakey 

I run `nix build .#pretalx --rebuild` on 0e6cba69ce544efbc2d958a7c5413459aa5045c3 three times, two of which failed some tests consistently and one of which failed to validate rebuild.
[pretalx-2025.1.0-build-log.txt](https://github.com/user-attachments/files/20658012/pretalx-2025.1.0-build-log.txt)

If I checkout this PR and rebase onto master, I get `FAILED tests/submission/test_submission_type_model.py::test_submission_type_string[1440-24 hours] - AssertionError: assert 'Test (24 Stunden)' == 'Test (24 hours)'` which never appeared on three trials on master, though could possibly because I was lucky.
