From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: 0-unstable-2020-11-26 -> 1.4.2
Date: Tue, 19 Nov 2024 18:01:31 +0000
Message-ID: <352617.rc1848821122@nixpkgs.nixlore.dev>
In-Reply-To: <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
References: <352617@nixpkgs.nixlore.dev> <352617.patch.f043602b93f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352617#discussion_r1848821122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -1,75 +1,63 @@
> [...]
> -
> -  patches = [
> -    # Remove outdated (pre-64bit) checks that would fail on modern platforms
> -    # (see description in patch file)
> -    ./0001-Remove-coherency-checks.patch
> -  ];
> +  ++ lib.optional stdenv.isDarwin Foundation
> +  ++ lib.optional stdenv.isLinux jack2;

```suggestion
  ++ lib.optional stdenv.hostPlatform.isDarwin Foundation
  ++ lib.optional stdenv.hostPlatform.isLinux jack2;
```
Same below
