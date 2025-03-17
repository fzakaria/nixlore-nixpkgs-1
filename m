From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 15:42:56 +0000
Message-ID: <374647.rc1999061062@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.2fcd77b3af07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999061062
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firezone-server/package.nix b/pkgs/by-name/fi/firezone-server/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  preBuild = ''
> +    cat >> config/config.exs <<EOF
> +    config :tailwind, path: "${lib.getExe tailwindcss_3}"
> +    config :esbuild, path: "${lib.getExe esbuild}"
> +    EOF
> +
> +    cat >> config/runtime.exs <<EOF
> +    config :tzdata, :data_dir, System.get_env("TZDATA_DIR")

```suggestion
    config :tzdata, :data_dir, System.fetch_env!("TZDATA_DIR")
```

This will fail if it's unset, rather than silently setting it to nil.
