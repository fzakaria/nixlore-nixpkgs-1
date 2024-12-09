From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcl: 0.10.9 -> 0.10.10
Date: Mon, 09 Dec 2024 14:48:26 +0000
Message-ID: <361641.r2489028754@nixpkgs.nixlore.dev>
In-Reply-To: <361641@nixpkgs.nixlore.dev>
References: <361641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361641#pullrequestreview-2489028754
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fixes linux-x86_64 too.

This is a good test to add to this package:

> kcl <(echo 'hello = "KCL"') | grep "hello: KCL"

Goal is to avoid this kind of regression in the future.

I'd use:
```
  doInstallCheck = true;
  installCheckPhase = ''
    runHook preInstallCheck
    set -o pipefail
    $out/bin/kcl --version | grep $version
    $out/bin/kcl <(echo 'hello = "KCL"') | grep "hello: KCL"
    runHook postInstallCheck
  '';
```

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
