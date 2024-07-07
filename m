From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.network: first/last and next addresses in a network
Date: Sun, 07 Jul 2024 13:31:07 +0000
Message-ID: <322004.rc1667695335@nixpkgs.nixlore.dev>
In-Reply-To: <322004.patch.ac56c456ebe4@nixpkgs.nixlore.dev>
References: <322004@nixpkgs.nixlore.dev> <322004.patch.ac56c456ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322004#discussion_r1667695335
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/network/default.nix b/lib/network/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +      }
> +      ```
> +
> +      # Arguments
> +
> +      - [addr] An IPv6 address with optional prefix length.
> +    */
> +    fromString =

Instead of modifying `fromString`, we should have something like `lib.ipv6.firstAddress` and `lib.ipv6.lastAddress`.
