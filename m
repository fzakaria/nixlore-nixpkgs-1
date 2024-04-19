From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gotosocial: 0.14.2 -> 0.15.0
Date: Fri, 19 Apr 2024 16:13:35 +0000
Message-ID: <303321.rc1572617860@nixpkgs.nixlore.dev>
In-Reply-To: <303321.patch.f92bbde73ffe@nixpkgs.nixlore.dev>
References: <303321@nixpkgs.nixlore.dev> <303321.patch.f92bbde73ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303321#discussion_r1572617860
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotosocial/default.nix b/pkgs/servers/gotosocial/default.nix
> @@ -41,22 +41,22 @@ buildGoModule rec {
> [...]
> -        "TestValidationTestSuite/TestValidateEmail"
>        ];
>      in
>      [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
>  
> -  passthru.tests.gotosocial = nixosTests.gotosocial;
> +  # test are unstable, see above
> +  # passthru.tests.gotosocial = nixosTests.gotosocial;

Integration tests are fine actually
```suggestion
  passthru.tests.gotosocial = nixosTests.gotosocial;
```
