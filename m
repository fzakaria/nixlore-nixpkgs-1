From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.reflex: disable flaky test
Date: Mon, 07 Jul 2025 13:53:17 +0000
Message-ID: <423001.rc2190190762@nixpkgs.nixlore.dev>
In-Reply-To: <423001.rc2190109723@nixpkgs.nixlore.dev>
References: <423001@nixpkgs.nixlore.dev> <423001.rc2190109723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423001#discussion_r2190190762
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflex/default.nix b/pkgs/development/python-modules/reflex/default.nix
> @@ -125,6 +125,8 @@ buildPythonPackage rec {
>      "test_state_with_invalid_yield"
>      # tries to run bun or npm
>      "test_output_system_info"
> +    # Comparison with magic string

I think the point was to have a comment like
```suggestion
    # Comparison with magic string
    # TODO: This test can be reenabled once click is updated to version <someversion>
```
