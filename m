From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] structurizr-cli: init at 2025.05.28
Date: Tue, 17 Jun 2025 19:59:58 +0000
Message-ID: <417630.rc2153064178@nixpkgs.nixlore.dev>
In-Reply-To: <417630.r2936907793@nixpkgs.nixlore.dev>
References: <417630@nixpkgs.nixlore.dev> <417630.r2936907793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417630#discussion_r2153064178
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/structurizr/package.nix b/pkgs/by-name/st/structurizr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Structurizr CLI for publishing C4 architecture diagrams and models";
> +    homepage = "https://github.com/structurizr/cli";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mhemeryck ];
> +    platforms = platforms.unix;
> +  };

1. Remove `with lib;`
2. Add sourceProvenance
3. platforms.unix -> platforms.all, since it seems to support Windows.
```suggestion
  meta = {
    description = "Structurizr CLI for publishing C4 architecture diagrams and models";
    homepage = "https://github.com/structurizr/cli";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ mhemeryck ];
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    platforms = lib.platforms.all;
  };
```
