From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnicli: init at 2025.4.0
Date: Sun, 13 Apr 2025 03:22:05 +0000
Message-ID: <397421.rc2040879787@nixpkgs.nixlore.dev>
In-Reply-To: <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
References: <397421@nixpkgs.nixlore.dev> <397421.patch.fe388d3f91d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397421#discussion_r2040879787
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/om/omnicli/package.nix b/pkgs/by-name/om/omnicli/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  checkPhase = ''
> +    cargo test -- \
> +      --skip internal::cache::up_environments::tests::up_environment::test_new_and_init \
> +      --skip internal::config::up::cargo_install::tests::install \
> +      --skip internal::config::up::github_release::tests::up
> +  '';

you should also leave a comment for why these are disabled
```suggestion
  checkFlags = [
    "--skip internal::cache::up_environments::tests::up_environment::test_new_and_init"
    "--skip internal::config::up::cargo_install::tests::install"
    "--skip internal::config::up::github_release::tests::up"
  ];
```
