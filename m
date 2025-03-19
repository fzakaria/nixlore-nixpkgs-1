From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 13:11:20 +0000
Message-ID: <362414.rc2003296348@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003296348
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +  postFixup =
> +    ''
> +      mkdir -p $out/nix-support
> +      echo "${defaultShellPath}" >> $out/nix-support/depends
> +      # The string literal specifying the path to the bazel-rc file is sometimes
> +      # stored non-contiguously in the binary due to gcc optimisations, which leads
> +      # Nix to miss the hash when scanning for dependencies
> +      echo "${bazelRC}" >> $out/nix-support/depends

That's pretty spooky!
