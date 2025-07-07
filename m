From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Mon, 07 Jul 2025 13:37:37 +0000
Message-ID: <423001.rc2190138560@nixpkgs.nixlore.dev>
In-Reply-To: <423001.rc2190109723@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev> <423001.rc2190109723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#discussion_r2190138560
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
> @@ -125,6 +125,8 @@ buildPythonPackage rec {
>      "test_state_with_invalid_yield"
>      # tries to run bun or npm
>      "test_output_system_info"
> +    # Comparison with magic string

broken pinning/magic string tests are common as deps get updated, and it's up to upstream IMO to bump their lockfiles and discover these. This does not affect correctness w.r.t. distribution
