From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel_7: 7.1.0 -> 7.1.2
Date: Wed, 29 May 2024 13:16:28 +0000
Message-ID: <314279.rc1618869273@nixpkgs.nixlore.dev>
In-Reply-To: <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
References: <314279@nixpkgs.nixlore.dev> <314279.patch.06ec8f8544da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314279#discussion_r1618869273
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/bazel-repository-cache.nix
> @@ -94,15 +132,21 @@ let
> [...]
> -      && builtins.isAttrs attrs && attrs ? name
> +      && value ? ruleClassName
> +      && (value.ruleClassName == "http_file"
> +      || value.ruleClassName == "http_archive"
> +      || value.ruleClassName == "http_jar"
> +      || value.ruleClassName == "_distdir_tar"
> +      || value.ruleClassName == "python_repository")
> +      && builtins.isAttrs attrs

Could we add a comment here to explain why this set of values, whether its exhaustive or not and other things youve noticed while coming up with this list, to help future people that may need to modify/debug this function in the future
