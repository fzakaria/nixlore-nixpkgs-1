From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirpstack: init at 4.10.2
Date: Mon, 25 Nov 2024 04:24:37 +0000
Message-ID: <358582.rc1855772627@nixpkgs.nixlore.dev>
In-Reply-To: <358582.patch.eb80e1822649@nixpkgs.nixlore.dev>
References: <358582@nixpkgs.nixlore.dev> <358582.patch.eb80e1822649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358582#discussion_r1855772627
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack/package.nix b/pkgs/by-name/ch/chirpstack/package.nix
> @@ -0,0 +1,258 @@
> [...]
> +      hash = "sha256-T2+N2U0QAVXQBXIvSgpOpO/XLNyAGmvH67VQbTkm2kk=";
> +    };
> +
> +    buildPhase = ''
> +      runPhase preBuild
> +
> +      substituteInPlace Makefile \
> +      --replace-fail "../proto" "${src}/api/proto" \

```suggestion
      --replace-fail "../proto" "${finalAttrs.src}/api/proto" \
```
