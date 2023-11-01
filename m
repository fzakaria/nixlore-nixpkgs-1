From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] bazel_7: init at 7.0.0
Date: Wed, 01 Nov 2023 02:13:45 +0000
Message-ID: <262152.rc1378325984@nixpkgs.nixlore.dev>
In-Reply-To: <262152.patch.166e47c58b24@nixpkgs.nixlore.dev>
References: <262152@nixpkgs.nixlore.dev> <262152.patch.166e47c58b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262152#discussion_r1378325984
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
> @@ -0,0 +1,124 @@
> [...]
> +
> +      # 2. --distdir format:
> +      # Just a file with the right basename
> +      # Mostly to keep old tests happy, and because symlinks cost nothing.
> +      # This is brittle because of expected file name conflicts
> +      ln -sn ${drv} $filename || true
> +    '')
> +    (builtins.attrValues requiredDeps ++ extraDeps)

`extraDeps` isn't used right now so maybe we don't need to add it yet? If it becomes necessary we can add it later.
