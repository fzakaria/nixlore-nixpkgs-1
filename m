From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/goss: init
Date: Thu, 26 Oct 2023 18:26:15 +0000
Message-ID: <263335.rc1373592477@nixpkgs.nixlore.dev>
In-Reply-To: <263335.patch.9fc549a6dfae@nixpkgs.nixlore.dev>
References: <263335@nixpkgs.nixlore.dev> <263335.patch.9fc549a6dfae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263335#discussion_r1373592477
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goss/default.nix b/pkgs/tools/misc/goss/default.nix
> @@ -26,17 +32,30 @@ buildGoModule rec {
> [...]
>      # Prometheus tests are skipped upstream
>      # See https://github.com/goss-org/goss/blob/master/ci/go-test.sh
>      "-skip" "^TestPrometheus"
>    ];
>  
> +  postInstall = let
> +    runtimeDependencies = [ bash getent ]
> +      ++ lib.optionals (!stdenv.isDarwin) [ systemd ];

Will be helpful once the BSDs get fully up and running

```suggestion
      ++ lib.optionals stdenv.isLinux [ systemd ];
```
