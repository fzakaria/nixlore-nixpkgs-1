From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nom: 2.10.0 -> 2.13.0
Date: Sun, 13 Jul 2025 14:07:05 +0000
Message-ID: <424441.rc2203402980@nixpkgs.nixlore.dev>
In-Reply-To: <424441.rc2203178537@nixpkgs.nixlore.dev>
References: <424441@nixpkgs.nixlore.dev> <424441.rc2203178537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424441#discussion_r2203402980
X-GitHub-Login: nadir-ishiguro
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

Thank you, that's very helpful. I'll check with upstream, they've been receptive in the past.

Meanwhile, I'll remove the `versionCheckHook` in this PR, as I think it's more of a nice-to-have.
