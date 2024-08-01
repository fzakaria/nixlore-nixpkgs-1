From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veloren: init at 0.16.0
Date: Thu, 01 Aug 2024 16:45:46 +0000
Message-ID: <267239.rc1700504251@nixpkgs.nixlore.dev>
In-Reply-To: <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
References: <267239@nixpkgs.nixlore.dev> <267239.patch.d8c0280c4120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267239#discussion_r1700504251
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
> @@ -0,0 +1,127 @@
> [...]
> +  '');
> +in
> +
> +rustPlatform.buildRustPackage {
> +  pname = "veloren";
> +  inherit src version;
> +
> +  cargoLock.lockFile = ./Cargo.lock;

Is there a reason we can't use the upstream lockfile? Using it might make this package easier to maintain, as well as [avoiding the undesired side effects listed here](https://github.com/NixOS/nixpkgs/issues/327063).

```nix
cargoLock.lockFile = src + "/Cargo.lock";
```
