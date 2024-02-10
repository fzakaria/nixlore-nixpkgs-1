From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimikatz: init at 2.2.0-20220919
Date: Sat, 10 Feb 2024 16:26:30 +0000
Message-ID: <287796.rc1485189797@nixpkgs.nixlore.dev>
In-Reply-To: <287796.rc1485187446@nixpkgs.nixlore.dev>
References: <287796@nixpkgs.nixlore.dev> <287796.rc1485187446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287796#discussion_r1485189797
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimikatz/package.nix b/pkgs/by-name/mi/mimikatz/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/gentilkiwi/mimikatz";
> +    description = "A little tool to play with Windows security";
> +    mainProgram = "mimikatz";
> +    license = with lib.licenses; [ cc-by-40 ];
> +    maintainers = with lib.maintainers; [ d3vil0p3r ];
> +    platforms = lib.platforms.all;

You can always build  `pkgsCross.mingw32.mimikatz` or `pkgsCross.mingwW64.mimikatz` instead. I don't think it's right to give the illusion that `mimikatz` can be executed elsewhere, especially considering the review of `mainProgram` above.
