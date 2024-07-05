From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_bluez:_5.75_=E2=86=92_5.76?=
Date: Fri, 05 Jul 2024 16:17:58 +0000
Message-ID: <322127.rc1666974302@nixpkgs.nixlore.dev>
In-Reply-To: <322127.rc1665554012@nixpkgs.nixlore.dev>
References: <322127@nixpkgs.nixlore.dev> <322127.rc1665554012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322127#discussion_r1666974302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
> @@ -18,17 +19,23 @@
> [...]
> +      url = "https://github.com/bluez/bluez/commit/5ebaeab4164f80539904b9a520d9b7a8307e06e2.patch";
> +      hash = "sha256-f1A8DmRPfm+zid4XMj1zsfcLZ0WTEax3YPbydKZF9RE=";
> +    })
> +  ]
>      # Disable one failing test with musl libc, also seen by alpine
>      # https://github.com/bluez/bluez/issues/726
> -    lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64)
> +    ++ lib.optional (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64)

If the test specifically fails on musl, we shouldn't really disable it everywhere.
