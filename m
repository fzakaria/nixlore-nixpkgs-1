From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] scx.full: 1.0.12 -> 1.0.13
Date: Fri, 13 Jun 2025 06:59:10 +0000
Message-ID: <416262.rc2144337370@nixpkgs.nixlore.dev>
In-Reply-To: <416262.patch.85826505f903@nixpkgs.nixlore.dev>
References: <416262@nixpkgs.nixlore.dev> <416262.patch.85826505f903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416262#discussion_r2144337370
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
> @@ -58,8 +58,14 @@ rustPlatform.buildRustPackage {
> [...]
> +  doCheck = true;
> +  checkFlags = [
> +    "--skip=compat::tests::test_ksym_exists"
> +    "--skip=compat::tests::test_read_enum"
> +    "--skip=compat::tests::test_struct_has_field"
> +    "--skip=cpumask"
> +    "--skip=topology"
> +  ];

Looks good! 

I'll test when I am a computer and then merge. 

I wonder if there's better interface for skipping tests in meson (`disabledTests` works for Python packages and CMake AFAIK).
