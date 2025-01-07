From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: init at 0-unstable-2024-10-31
Date: Tue, 07 Jan 2025 02:45:06 +0000
Message-ID: <362006.rc1904838730@nixpkgs.nixlore.dev>
In-Reply-To: <362006.rc1870924252@nixpkgs.nixlore.dev>
References: <362006@nixpkgs.nixlore.dev> <362006.rc1870924252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362006#discussion_r1904838730
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luci-go/package.nix b/pkgs/by-name/lu/luci-go/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LUCI services and tools in Go";
> +    homepage = "https://chromium.googlesource.com/infra/luci/luci-go/";
> +    changelog = "https://chromium.googlesource.com/infra/luci/luci-go/+log?s=${commit}";
> +    license = with licenses; [ asl20 ];
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ gm6k ];

The tree-wide changes that are supposed to remove this pattern haven't been merged yet; a lot of work still has to be done to ensure removing `with lib;` from packages doesn't break evaluation. Still, it's good to prevent new additions.

This pattern is technically documented on [nix.dev](https://nix.dev/guides/best-practices.html#with-scopes).
