From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] container: init at 0.1.0
Date: Sat, 14 Jun 2025 13:03:13 +0000
Message-ID: <415888.rc2146937264@nixpkgs.nixlore.dev>
In-Reply-To: <415888.rc2142123676@nixpkgs.nixlore.dev>
References: <415888@nixpkgs.nixlore.dev> <415888.rc2142123676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415888#discussion_r2146937264
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/container/package.nix b/pkgs/by-name/co/container/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    license = lib.licenses.asl20;
> +    mainProgram = "container";
> +    maintainers = with lib.maintainers; [
> +      xiaoxiangmoe
> +    ];
> +    platforms = [
> +      "aarch64-darwin"
> +    ];

I looked into building from source and it seems that at least Xcode 26 (which is still in beta) is needed and Swift > 6.x (nixpkgs version is 5.8). So updating the whole toolchain, only to be able to build this from source surely is asking too much.

Happy to proceed with this binary PR for the time being.
