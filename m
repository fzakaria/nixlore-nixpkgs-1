From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.gitdb: 4.0.10 -> 4.0.11
Date: Tue, 21 Nov 2023 15:40:38 +0000
Message-ID: <268913.c1821169948@nixpkgs.nixlore.dev>
In-Reply-To: <268913@nixpkgs.nixlore.dev>
References: <268913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268913#issuecomment-1821169948
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could I request removal of `skytemple` changes from this pull request? Those packages were already broken before, this change isn't responsible for those issues.

Essentially, those changes are incorrect: SkyTemple 1.5.5 is incompatible with skytemple-files and skytemple-dtef at version 1.6 (the application won't even boot when using 1.6, and even if it did, it probably wouldn't go well). SkyTemple is essentially a large program made out of multiple Python packages and the versions are expected to be kept in sync. Offline version of `test_fetch_portraits` and `test_to_pil_debug` shouldn't fail, it suggests that something is wrong with image encoding (but I need to look further into what's going on).
