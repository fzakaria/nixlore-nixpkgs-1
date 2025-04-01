From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: reduce closure size to avoid infrecs, remove allowGitDependencies flag
Date: Tue, 01 Apr 2025 07:49:11 +0000
Message-ID: <394853.c2768488763@nixpkgs.nixlore.dev>
In-Reply-To: <394853@nixpkgs.nixlore.dev>
References: <394853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394853#issuecomment-2768488763
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have rebuilds because of the `useFetchCargoVendor` and `cargoHash` values are passed to the builder even if they don't do anything.

I could revert back to using `cargoDeps = rustPlatform.fetchCargoVendor {...}` so that there would be no rebuilds.
Is that better?
