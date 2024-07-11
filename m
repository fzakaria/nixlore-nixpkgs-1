From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openai-triton: unbreak cuda
Date: Thu, 11 Jul 2024 12:44:47 +0000
Message-ID: <326228.rc1673950644@nixpkgs.nixlore.dev>
In-Reply-To: <326228.patch.d72553b426fa@nixpkgs.nixlore.dev>
References: <326228@nixpkgs.nixlore.dev> <326228.patch.d72553b426fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326228#discussion_r1673950644
X-GitHub-Login: SomeoneSerge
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

To keep the track of the history, the pin was introduced in https://github.com/NixOS/nixpkgs/pull/258328/files#diff-7c765cc9768cdae049f8712b4ef719bc94ec8ec2e8df2dd50ddf14c6acd4e580R8354; presumably because of the upstream change, but idk
