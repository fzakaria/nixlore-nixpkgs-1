From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PCBox: init at r14275.86b6d80
Date: Tue, 28 May 2024 07:02:50 +0000
Message-ID: <315257.rc1616700641@nixpkgs.nixlore.dev>
In-Reply-To: <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
References: <315257@nixpkgs.nixlore.dev> <315257.patch.f8657eb70bb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315257#discussion_r1616700641
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/pcbox/default.nix b/pkgs/applications/emulators/pcbox/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +
> +  cmakeFlags =
> +    lib.optional stdenv.isDarwin "-DCMAKE_MACOSX_BUNDLE=OFF"
> +    ++ lib.optional enableNewDynarec "-DNEW_DYNAREC=ON"
> +    ++ lib.optional enableVncRenderer "-DVNC=ON"
> +    ++ lib.optional (!enableDynarec) "-DDYNAREC=OFF"
> +    ++ lib.optional (!unfreeEnableDiscord) "-DDISCORD=OFF";
> +

These can probly be simplefied with `lib.cmakeBool` but not a 100% sure on that.
