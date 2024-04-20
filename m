From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vale-ls: init at 0.3.7-unstable-2024-03-13
Date: Sat, 20 Apr 2024 17:04:41 +0000
Message-ID: <304375.rc1573343032@nixpkgs.nixlore.dev>
In-Reply-To: <304375.patch.660c517c2d7a@nixpkgs.nixlore.dev>
References: <304375@nixpkgs.nixlore.dev> <304375.patch.660c517c2d7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304375#discussion_r1573343032
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vale-ls/package.nix b/pkgs/by-name/va/vale-ls/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  buildInputs = [ openssl ];
> +
> +  # The following tests are reaching to the network.
> +  checkFlags = [
> +    "--skip=vale::tests"
> +  ];

Can you something along the following lines, so this package isn't broken on `aarch64`?

```suggestion
  checkFlags = [
    # The following tests are reaching to the network.
    "--skip=vale::tests"
  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
    # This test does not account for the existence of aarch64-linux machines,
    # despite upstream shipping artifacts for that architecture
    "--skip=utils::tests::arch"
  ];
```
