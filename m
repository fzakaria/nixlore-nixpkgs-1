From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 2.5.11 -> 2.5.15, ruby.rubygems: 3.5.11 -> 3.5.15
Date: Sun, 28 Jul 2024 12:52:43 +0000
Message-ID: <321040.c2254508911@nixpkgs.nixlore.dev>
In-Reply-To: <321040@nixpkgs.nixlore.dev>
References: <321040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321040#issuecomment-2254508911
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ruby.rubygems upgrade broke the mastodon build, see on Hydra: https://hydra.nixos.org/build/267248005

rubygems 3.5.15 looks suspect because it introduces some changes on lock file management:

* https://github.com/rubygems/rubygems/releases/tag/v3.5.15
* https://github.com/rubygems/rubygems/pull/7806

Tested locally, https://github.com/rubygems/rubygems/pull/7806 (rubygems 3.5.15) is indeed the cause
