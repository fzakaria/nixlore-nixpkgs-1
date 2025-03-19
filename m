From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.1.1
Date: Wed, 19 Mar 2025 12:36:59 +0000
Message-ID: <362414.rc2003226747@nixpkgs.nixlore.dev>
In-Reply-To: <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
References: <362414@nixpkgs.nixlore.dev> <362414.patch.fae10f50108a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362414#discussion_r2003226747
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -0,0 +1,836 @@
> [...]
> +      # action environment to a non hermetic value (e.g. "/usr/local/bin").
> +      # This is non hermetic on non-nixos systems. On NixOS, bazel cannot find the required binaries.
> +      # So we are replacing this bazel paths by defaultShellPath,
> +      # improving hermeticity and making it work in nixos.
> +      (substituteAll {
> +        src = ./strict_action_env.patch;
> +        strictActionEnvPatch = defaultShellPath;
> +      })

```suggestion
      (replaceVars ./strict_action_env.patch {
        strictActionEnvPatch = defaultShellPath;
      })
```
