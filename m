From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: Add package warnings
Date: Tue, 25 Nov 2025 17:50:05 +0000
Message-ID: <338267.rc2560909352@nixpkgs.nixlore.dev>
In-Reply-To: <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
References: <338267@nixpkgs.nixlore.dev> <338267.patch.1af96feded78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338267#discussion_r2560909352
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -328,6 +392,13 @@ let
> [...]
>      insecure = bool;
> +    # This is checked in more detail further down
> +    problems = attrsOf (attrsOf any);
> +    problemTypes = {
> +      kind = enum problemKindsManual;
> +      message = str;
> +      urls = listOf str;
> +    };

This should be moved, this here would be for adding `meta.problemTypes =` support.
