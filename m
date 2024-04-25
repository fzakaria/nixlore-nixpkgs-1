From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rifiuti: init at 20040505_1
Date: Thu, 25 Apr 2024 05:43:28 +0000
Message-ID: <289762.rc1578899682@nixpkgs.nixlore.dev>
In-Reply-To: <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
References: <289762@nixpkgs.nixlore.dev> <289762.patch.b4d35e2746f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289762#discussion_r1578899682
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rifiuti/package.nix b/pkgs/by-name/ri/rifiuti/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    hash = "sha256-bVPz0nXexGtQtXxGb3Mc79tzyZikc7KxNNWuvgu6pQ0=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://salsa.debian.org/pkg-security-team/rifiuti/-/raw/f237358a91b12776beb9942c79ccb3aea180968a/debian/patches/add-GCC-hardening";
> +      hash = "sha256-4cQSNtnHRD88TEP2iESgFlY16Y8WZZityIQh+M1kchQ=";
> +    })

Consider adding the name attribute like so:
```suggestion
    (fetchpatch {
      name = "add-GCC-hardening.patch";
      url = "https://salsa.debian.org/pkg-security-team/rifiuti/-/raw/f237358a91b12776beb9942c79ccb3aea180968a/debian/patches/add-GCC-hardening";
      hash = "sha256-4cQSNtnHRD88TEP2iESgFlY16Y8WZZityIQh+M1kchQ=";
    })
```
