From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] falkor: init at 0.0.92
Date: Sat, 04 Jan 2025 18:27:56 +0000
Message-ID: <357021.rc1903136201@nixpkgs.nixlore.dev>
In-Reply-To: <357021.rc1847569292@nixpkgs.nixlore.dev>
References: <357021@nixpkgs.nixlore.dev> <357021.rc1847569292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357021#discussion_r1903136201
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/falkor/package.nix b/pkgs/by-name/fa/falkor/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Electron-based gaming hub";
> +    homepage = "https://github.com/Team-Falkor/app";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ icedborn ];
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];

Yes, this is to put a light load on nix cache. These packages are not source builds, so it's safe to let them build locally.

This is not required persay, but [good practice](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20hydraPlatforms&type=code).
