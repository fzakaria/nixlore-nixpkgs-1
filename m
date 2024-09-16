From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fscryptctl: 1.0.0 -> 1.2.0
Date: Mon, 16 Sep 2024 15:15:24 +0000
Message-ID: <338344.rc1761356976@nixpkgs.nixlore.dev>
In-Reply-To: <338344.patch.840e9ca127fe@nixpkgs.nixlore.dev>
References: <338344@nixpkgs.nixlore.dev> <338344.patch.840e9ca127fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338344#discussion_r1761356976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fscryptctl/package.nix b/pkgs/by-name/fs/fscryptctl/package.nix
> @@ -32,10 +39,10 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    inherit (src.meta) homepage;
> -    changelog = "https://github.com/google/fscryptctl/releases/tag/v${version}";
> -    license = licenses.asl20;
> -    platforms = platforms.linux;
> -    maintainers = with maintainers; [ primeos ];
> +    inherit (finalAttrs.src.meta) homepage;
> +    changelog = "https://github.com/google/fscryptctl/blob/master/NEWS.md";

We should put src.rev into the URL so that it matches with the version we have. Also maybe add the anchor.
