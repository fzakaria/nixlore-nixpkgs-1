From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chirpstack: init at 4.10.2
Date: Mon, 25 Nov 2024 21:07:06 +0000
Message-ID: <358582.rc1857346685@nixpkgs.nixlore.dev>
In-Reply-To: <358582.rc1855772627@nixpkgs.nixlore.dev>
References: <358582@nixpkgs.nixlore.dev> <358582.rc1855772627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358582#discussion_r1857346685
X-GitHub-Login: stv0g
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

This is actually intended here as the Protobuf definitions for `api/grpc-web` are located in `api/proto`.
