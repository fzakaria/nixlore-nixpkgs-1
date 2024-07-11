From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openai-triton: unbreak cuda
Date: Thu, 11 Jul 2024 18:00:04 +0000
Message-ID: <326228.rc1674440796@nixpkgs.nixlore.dev>
In-Reply-To: <326228.rc1673950644@nixpkgs.nixlore.dev>
References: <326228@nixpkgs.nixlore.dev> <326228.rc1673950644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326228#discussion_r1674440796
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -48,9 +48,12 @@ buildPythonPackage rec {
>          url = "https://github.com/openai/triton/commit/52c146f66b79b6079bcd28c55312fc6ea1852519.patch";
>          hash = "sha256-098/TCQrzvrBAbQiaVGCMaF3o5Yc3yWDxzwSkzIuAtY=";
>        })
> +
> +      # Upstream startded pinning CUDA version and falling back to downloading from Conda
> +      # in https://github.com/triton-lang/triton/pull/1574/files#diff-eb8b42d9346d0a5d371facf21a8bfa2d16fb49e213ae7c21f03863accebe0fcfR120-R123
> +      ./0000-dont-download-ptxas.patch

I'm not seeing `0000-dont-download-ptxas.patch` being added/modified in this PR... perhaps I'm missing something?
