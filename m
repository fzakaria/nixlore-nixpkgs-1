From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Allow redeploying to interactive tests
Date: Thu, 08 Aug 2024 13:56:30 +0000
Message-ID: <281331.rc1709568954@nixpkgs.nixlore.dev>
In-Reply-To: <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev> <281331.patch.770bf1ce88ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331#discussion_r1709568954
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/running-nixos-tests-interactively.section.md b/nixos/doc/manual/development/running-nixos-tests-interactively.section.md
> @@ -90,6 +107,35 @@ $ ./result/bin/nixos-test-driver --keep-vm-state
> [...]
> +
> +```py
> +>>> rebuild("nix-build . -A nixosTests.login.driverInteractive")
> +```
> +
> +By default the new `nixos-test-driver` executable is assumed to be located at
> +the same place the running driver was launched from. This works because the
> +`reuslt/` symlink is updated to point at the new derivation. If needed, the path

```suggestion
`result/` symlink is updated to point at the new derivation output. If needed, the path
```

(not the `.drv`)
