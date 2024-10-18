From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.obs-multi-rtmp: fix build
Date: Fri, 18 Oct 2024 09:26:37 +0000
Message-ID: <349358.rc1806184491@nixpkgs.nixlore.dev>
In-Reply-To: <349358.rc1805690261@nixpkgs.nixlore.dev>
References: <349358@nixpkgs.nixlore.dev> <349358.rc1805690261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349358#discussion_r1806184491
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-multi-rtmp/default.nix
> @@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-MRBQY9m6rj8HVdn58mK/Vh07FSm0EglRUaP20P3FFO4=";
>    };
>  
> +  patches = [ ./fix-qt.patch ];

It looks like there are no cleanly-applying patches available (seemingly due to this merge: https://github.com/sorayuki/obs-multi-rtmp/commit/33b33a11cb03b74d5c77e0434b440957121b3b0b), so I've had to use `includes` to just patch `CMakeLists.txt` (the patch was failing on `CMakePresets.json`, which conflicted in that merge).
