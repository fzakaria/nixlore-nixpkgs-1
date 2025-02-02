From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalene: 1.5.49 -> 1.5.51
Date: Sun, 02 Feb 2025 19:55:42 +0000
Message-ID: <376439.rc1938565666@nixpkgs.nixlore.dev>
In-Reply-To: <376439.rc1938490781@nixpkgs.nixlore.dev>
References: <376439@nixpkgs.nixlore.dev> <376439.rc1938490781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376439#discussion_r1938565666
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -109,5 +109,15 @@ buildPythonPackage rec {
> [...]
> +    # Darwin builds 1) assume aarch64 and 2) mistakenly compile one part as
> +    # x86 and the other as arm64 then tries to link them into a single binary
> +    # and that fails.
> +    badPlatforms = [
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

Done.
