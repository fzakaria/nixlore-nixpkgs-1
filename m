From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.langchain*: fix automatic updates
Date: Wed, 19 Mar 2025 09:29:14 +0000
Message-ID: <390196.rc2002870954@nixpkgs.nixlore.dev>
In-Reply-To: <390196.patch.1d51451075e0@nixpkgs.nixlore.dev>
References: <390196@nixpkgs.nixlore.dev> <390196.patch.1d51451075e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390196#discussion_r2002870954
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
> @@ -144,11 +148,14 @@ buildPythonPackage rec {
> [...]
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "^langchain==([0-9.]+)$"
> +    ];
>    };
> +  # updates the wrong fetcher rev attribute
> +  passthru.skipBulkUpdate = true;

Shouldn't this one be removed too?
