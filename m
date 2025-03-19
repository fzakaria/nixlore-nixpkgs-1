From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Wed, 19 Mar 2025 18:20:31 +0000
Message-ID: <390196.rc2003983714@nixpkgs.nixlore.dev>
In-Reply-To: <390196.patch.1d51451075e0@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev> <390196.patch.1d51451075e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#discussion_r2003983714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain-aws/default.nix b/pkgs/development/python-modules/langchain-aws/default.nix
> @@ -64,11 +68,14 @@ buildPythonPackage rec {
> [...]
> -    skipBulkUpdate = true;
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^langchain-aws==([0-9.]+)$"
> +    ];
>    };
> +  # updates the wrong fetcher rev attribute

We should keep the passthru combined
