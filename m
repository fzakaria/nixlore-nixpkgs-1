From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Sage: Fix on Darwin
Date: Mon, 30 Oct 2023 03:24:32 +0000
Message-ID: <264126.c1784415290@nixpkgs.nixlore.dev>
In-Reply-To: <264126@nixpkgs.nixlore.dev>
References: <264126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264126#issuecomment-1784415290
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed **fpylll** by disabling `HAVE_LONG_DOUBLE` in both fplll and fpylll. I backported a patch from the 0.6.0 release of fpylll because updating would require switching to Cython3, which causes conflicts with other packages in Sage that use Cython2. We should update all packages to Cython3 at the same time when Sage adds support for it, probably as part of the [10.2](https://github.com/sagemath/sage/wiki/Sage-10.2-Release-Tour) release.
