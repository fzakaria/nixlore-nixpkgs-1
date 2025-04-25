From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.2.12 -> 0.2.13
Date: Fri, 25 Apr 2025 12:04:39 +0000
Message-ID: <401726.rc2060116649@nixpkgs.nixlore.dev>
In-Reply-To: <401726.patch.7aa5920a811a@nixpkgs.nixlore.dev>
References: <401726@nixpkgs.nixlore.dev> <401726.patch.7aa5920a811a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401726#discussion_r2060116649
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paretosecurity/package.nix b/pkgs/by-name/pa/paretosecurity/package.nix
> @@ -17,17 +17,18 @@ buildGoModule (finalAttrs: {
> [...]
> -    hash = "sha256-KJs4xC3EtGG4116UE+oIEwAMcuDWIm9gqgZY+Bv14ac=";
> +    hash = "sha256-G2An1Br/NJcIEKaM/pPEGkJazD9UFypRZ/KLmqkNUTo=";
>    };
>  
> -  vendorHash = "sha256-3plpvwLe32AsGuVzdM2fSmTPkKwRFmhi651NEIRdOxw=";
> +  vendorHash = "sha256-YnyACP/hJYxi4AWMwr0We4YUTbWwahKAIYN6RnHmzls=";
>    proxyVendor = true;
> +  subPackages = ["cmd/paretosecurity"];

This is needed to prevent nix from building the Windows agent (that is in the same repo).
