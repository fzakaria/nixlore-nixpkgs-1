From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: 2.10.0 -> 2.13.0
Date: Sun, 13 Jul 2025 06:41:06 +0000
Message-ID: <424441.rc2203178537@nixpkgs.nixlore.dev>
In-Reply-To: <424441.patch.02f7b8e2b89c@nixpkgs.nixlore.dev>
References: <424441@nixpkgs.nixlore.dev> <424441.patch.02f7b8e2b89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424441#discussion_r2203178537
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nom/package.nix b/pkgs/by-name/no/nom/package.nix
> @@ -2,22 +2,37 @@
> [...]
> +    "-X 'main.version=${version}'"
> +  ];
> +
> +  nativeInstallCheckInputs = [
> +    versionCheckHook
> +  ];
> +  doInstallCheck = true;
> +  versionCheckProgramArg = "version";

`versionCheckHook` runs the program without any environment variables by default. `env -i nom` fails with:

```
config.New: neither $XDG_CONFIG_HOME nor $HOME are defined
```

ideally the program is patched so doesn't do that. It should print the version regardless of any environment problems.

Or you can use `versionCheckKeepEnvironment = [ "HOME" ];`
