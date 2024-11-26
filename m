From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix flaky test
Date: Tue, 26 Nov 2024 16:19:24 +0000
Message-ID: <358227.rc1858846981@nixpkgs.nixlore.dev>
In-Reply-To: <358227.patch.f634fa26cc24@nixpkgs.nixlore.dev>
References: <358227@nixpkgs.nixlore.dev> <358227.patch.f634fa26cc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227#discussion_r1858846981
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -44,5 +44,10 @@ buildNodejs {
>        stripLen = 1;
>        hash = "sha256-6y3aEqxNC4iTQEv1oewodJrhOHxjp5xZMq1P1QL94Rg=";
>      })
> +    # fixes test failure, remove once included in release
> +    (fetchpatch {

```suggestion
    (fetchpatch2 {
```
