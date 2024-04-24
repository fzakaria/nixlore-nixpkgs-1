From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 8.2.4 -> 9.0.0
Date: Wed, 24 Apr 2024 17:20:01 +0000
Message-ID: <298097.rc1578256050@nixpkgs.nixlore.dev>
In-Reply-To: <298097.patch.3f878c71e15b@nixpkgs.nixlore.dev>
References: <298097@nixpkgs.nixlore.dev> <298097.patch.3f878c71e15b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298097#discussion_r1578256050
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -274,6 +265,7 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ eelco qyliss ];
>      platforms = platforms.unix;
> +    broken = stdenv.hostPlatform.system == "x86_64-darwin";

could you leave a comment here letting others know it was marked "broken" out of caution and lack of hardware to use for testing when it was updated?

just to make sure nobody tries to actually find breakage where there might be none
