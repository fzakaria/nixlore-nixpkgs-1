From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tere: 1.5.0 -> 1.5.1-unstable-2024-04-01
Date: Sun, 07 Apr 2024 04:32:15 +0000
Message-ID: <298527.rc1554813774@nixpkgs.nixlore.dev>
In-Reply-To: <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
References: <298527@nixpkgs.nixlore.dev> <298527.patch.36e4dfdaac2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298527#discussion_r1554813774
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tere/default.nix b/pkgs/tools/misc/tere/default.nix
> @@ -2,16 +2,21 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-Y2Zgo/VAJxzQd2cXxyiJS5AqcVRClAuUsEogivK3EJw=";
> +  cargoHash = "sha256-8Hf0gBUFhN6X+/UpBNHrEP5EAFcWrUfIe5EhYQ5Rlno=";
> +
> +  patches = [
> +    ./failing-tests.patch
> +  ];

You can skip tests without adding a patch file using `checkFlags` as such:
```nix
  checkFlags = [
    "--skip=test_case_sensitive_mode_change"
    "--skip=output_on_exit_without_cd"
    "--skip=basic_run"
    "--skip=first_run_prompt_accept"
    "--skip=first_run_prompt_cancel"
  ];
```

It'd help to add a comment as to why the tests are skipped, and linking the related github issue.
