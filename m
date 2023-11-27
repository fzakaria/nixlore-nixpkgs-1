From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Mon, 27 Nov 2023 23:19:34 +0000
Message-ID: <267525.rc1406886162@nixpkgs.nixlore.dev>
In-Reply-To: <267525.patch.9deb60f5ed54@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev> <267525.patch.9deb60f5ed54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#discussion_r1406886162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer-cli/package.nix b/pkgs/by-name/de/devcontainer-cli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "CLI tool for working with vscode devcontainers";
> +    homepage = "https://github.com/devcontainers/cli";
> +    changelog = let
> +      versionWithoutDots = builtins.replaceStrings ["."] [""] version;
> +    in "https://github.com/devcontainers/cli/blob/main/CHANGELOG.md#versionWithoutDots";

```suggestion
    changelog = "https://github.com/devcontainers/cli/blob/main/CHANGELOG.md#${lib.replaceStrings ["."] [""] version}";
```
