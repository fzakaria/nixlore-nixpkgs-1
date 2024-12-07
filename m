From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblast: init at 0.7.0
Date: Sat, 07 Dec 2024 20:16:44 +0000
Message-ID: <343460.rc1874558192@nixpkgs.nixlore.dev>
In-Reply-To: <343460.rc1874405989@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev> <343460.rc1874405989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460#discussion_r1874558192
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sb/sblast/package.nix b/pkgs/by-name/sb/sblast/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    makeBinaryWrapper
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/sblast \
> +        --suffix PATH : ${lib.makeBinPath [ pulseaudio ]}

seems like it 😅
fixed, and updated the PR with a passthru test that would have caught this.  (review note: `buildGoModule` doesn't support `(finalAttrs: ...)` closures, so had to use recursion to get access to `self` for use in tests.)
