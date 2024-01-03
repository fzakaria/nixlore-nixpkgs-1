From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Wed, 03 Jan 2024 16:48:28 +0000
Message-ID: <278498.rc1440670628@nixpkgs.nixlore.dev>
In-Reply-To: <278498.rc1440567146@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev> <278498.rc1440567146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#discussion_r1440670628
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/by/bytecode-viewer/package.nix b/pkgs/by-name/by/bytecode-viewer/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A Java 8+ Jar & Android APK Reverse Engineering Suite";
> +    mainProgram = "bytecode-viewer";
> +    homepage = "https://github.com/Konloch/bytecode-viewer";
> +    maintainers = with maintainers; [ d3vil0p3r ];
> +    platforms = with platforms; linux ++ darwin;
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];

Yes @OPNA2608 . If I do it by Maven, it fails when running one of the tests due to an error saying that a path to file `/nix/store/<path-to>/windres` does not exist, despite it exists. I suspect that the test tries to access to Internet and it crashes on that error.
