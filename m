From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: split outputs, better platform support, and general cleanup.
Date: Fri, 08 Nov 2024 02:10:26 +0000
Message-ID: <293962.rc1833606355@nixpkgs.nixlore.dev>
In-Reply-To: <293962.r2422543744@nixpkgs.nixlore.dev>
References: <293962@nixpkgs.nixlore.dev> <293962.r2422543744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293962#discussion_r1833606355
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -169,68 +187,105 @@ stdenv.mkDerivation (self: {
> [...]
> +
>    meta = with lib; {
>      description = "Retargetable machine-code decompiler based on LLVM";
>      homepage = "https://retdec.com";
>      license = licenses.mit;
>      maintainers = with maintainers; [ katrinafyi ];
> -    platforms = [ "x86_64-linux" ];
>    };

`platforms` should be set, even if it’s to `lib.platforms.all` (though I’d be shocked if this derivation is that portable).
