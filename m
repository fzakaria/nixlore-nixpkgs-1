From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-parallel: init 1.18.1
Date: Sat, 17 Aug 2024 08:27:10 +0000
Message-ID: <334966.rc1720739726@nixpkgs.nixlore.dev>
In-Reply-To: <334966.patch.6dccc1a420a5@nixpkgs.nixlore.dev>
References: <334966@nixpkgs.nixlore.dev> <334966.patch.6dccc1a420a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334966#discussion_r1720739726
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "rust-parallel";
> +    rev = "v${version}";
> +    hash = "sha256-4f/JE8KWYDdLwx+bCSSbz0Cpfy/g3WIaRzqCvUix4t0=";
> +  };
> +
> +  cargoHash = "sha256-bhwA2Acl10Rz5uRxJT+RagDZloeztM2eWJmkHV6Ib6c=";
> +
> +  doCheck = false; # tests hard code /bin/bash

```suggestion
  postPatch = ''
    substituteInPlace tests/dummy_shell.sh \
      --replace "/bin/bash" "${bash}/bin/bash"
  '';

  checkFlags = [
    "--skip=runs_echo_commands_dry_run"

    "--skip=runs_regex_command_with_dollar_signs"
    "--skip=runs_regex_from_command_line_args_nomatch_1"
    "--skip=runs_regex_from_input_file_badline_j1"
  ];
```

I don't know why disabling last three tests is required though, I think better disabling individual test(s) if possible. (unless that are major part of tests.) In this case without patch 8 out of 27. With patch above 4 tests are failing.
