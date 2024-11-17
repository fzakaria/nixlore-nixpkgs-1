From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rustPlatform.fetchCargoVendor: init
Date: Sun, 17 Nov 2024 11:17:05 +0000
Message-ID: <349360.c2481190153@nixpkgs.nixlore.dev>
In-Reply-To: <349360@nixpkgs.nixlore.dev>
References: <349360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349360#issuecomment-2481190153
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, importCargoLock should also "suffer" from the same storage problem, since it doesn't use its internal FODs directly either.
(for git, it's workspace normalization, using python) (for non-git, it just uses tar, so it should encounter less rebuilds).

This means that fetchCargoVendor should not be worsening the storage situation by much, compared to importCargoLock
