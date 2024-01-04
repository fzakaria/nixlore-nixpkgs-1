From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalpel: init at 2.1
Date: Thu, 04 Jan 2024 20:38:43 +0000
Message-ID: <278750.rc1442231934@nixpkgs.nixlore.dev>
In-Reply-To: <278750.rc1442216098@nixpkgs.nixlore.dev>
References: <278750@nixpkgs.nixlore.dev> <278750.rc1442216098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278750#discussion_r1442231934
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scalpel/package.nix b/pkgs/by-name/sc/scalpel/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/sleuthkit/scalpel";
> +    description = "Recover files based on their headers, footers and internal data structures, based on Foremost";
> +    mainProgram = "scalpel";
> +    maintainers = with maintainers; [ shard7 ];
> +    platforms = platforms.unix;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode binaryBytecode ];

Actually `binaryByteCode` can be removed, I was checking the usage of certain libraries in the code, but the only lib is `libscalpel` and it's built from source.
