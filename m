From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cosh: init at unstable-2024-01-27
Date: Mon, 18 Nov 2024 13:46:28 +0000
Message-ID: <290513.rc1846617448@nixpkgs.nixlore.dev>
In-Reply-To: <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
References: <290513@nixpkgs.nixlore.dev> <290513.patch.520f54bb47e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290513#discussion_r1846617448
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosh/package.nix b/pkgs/by-name/co/cosh/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # the tests try to read /etc/localtime which is unavailable under the sandbox
> +  doCheck = false;
> +
> +  nativeBuildInputs = [ pkg-config rustPlatform.bindgenHook ];
> +  buildInputs = [ openssl ];
> +
> +  cargoLock.lockFile = ./Cargo.lock;

```suggestion
```
There is a lock file upstream.
