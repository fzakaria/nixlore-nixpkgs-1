From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatsu-dl: init at v 0.5
Date: Fri, 24 Jan 2025 14:14:28 +0000
Message-ID: <375562.rc1928746724@nixpkgs.nixlore.dev>
In-Reply-To: <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
References: <375562@nixpkgs.nixlore.dev> <375562.patch.541a8b66e6ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375562#discussion_r1928746724
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotatsu-dl/package.nix b/pkgs/by-name/ko/kotatsu-dl/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  src = pkgs.fetchurl {
> +    url = "https://github.com/KotatsuApp/kotatsu-dl/releases/download/v${version}/kotatsu-dl.jar";
> +    sha256 = "sha256-GI/PLt8wbVs2R78PbQg/9/Rea33j6CFQjuqhYIQGimM=";
> +  };
> +
> +  # Skip the unpackPhase since it's just a JAR file, not an archive
> +  phases = [ "installPhase" ];

When building from source with the correct fetcher, this will not be needed.
