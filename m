From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:56:07 +0000
Message-ID: <362414.rc2003266425@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003266425
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +      # JAVA_HOME set to the exact version required by the project.
> +      # With more code, we could define java toolchains for all the java versions
> +      # supported by the jdk as in rules_java's
> +      # toolchains/local_java_repository.bzl, but this is not implemented here.
> +      # To recover vanilla behavior, non NixOS users can set
> +      # --{,tool_}java_runtime_version=remote_jdk, effectively reverting the
> +      # effect of this patch and the fake system bazelrc.
> +      ./java_toolchain.patch

I appreciate this commentary. Placing it in the commit message of the patch would be excellent, as it's even more in context than here, 450 lines into the derivation.
