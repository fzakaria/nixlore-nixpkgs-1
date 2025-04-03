From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsd: set rundir deterministically for reproducible builds
Date: Thu, 03 Apr 2025 09:52:02 +0000
Message-ID: <394335.rc2026625090@nixpkgs.nixlore.dev>
In-Reply-To: <394335.rc2026545602@nixpkgs.nixlore.dev>
References: <394335@nixpkgs.nixlore.dev> <394335.rc2026545602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394335#discussion_r2026625090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpsd/package.nix b/pkgs/by-name/gp/gpsd/package.nix
> @@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/gpsd/gpsd/-/commit/9157b1282d392b2cc220bafa44b656d6dac311df.patch";
>        hash = "sha256-kFMn4HgidQvHwHfcSNH/0g6i1mgvEnZfvAUDPU4gljg=";
>      })
> -  ];
> +  ] ++ (if stdenv.hostPlatform.isLinux then [ ./sconstrict-rundir-fixes.patch ] else [ ]);

But only after a the contributor opened the PR and waited for a bit. If we make the patch unconditional it is immediately noticed and requires less round trips. 

Also fixing the condition from upstream is not staying less close to upstream.
