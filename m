From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlflow: 2.14.3 -> 2.16.2
Date: Tue, 08 Oct 2024 07:29:54 +0000
Message-ID: <347104.rc1791347471@nixpkgs.nixlore.dev>
In-Reply-To: <347104.patch.8e03a09b7606@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev> <347104.patch.8e03a09b7606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104#discussion_r1791347471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -1,36 +1,43 @@
> -{ python3, writeText}:
> +{
> +  python3Packages,
> +  writeText,
> +  python,

The top-level `python` attribute is a deprecated alias, and that's detected by ofBorg eval.  Perhaps just use `python3Packages.python`?  (for easier overrides)
