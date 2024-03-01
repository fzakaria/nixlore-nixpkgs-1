From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kyverno-chainsaw: init at 0.1.7
Date: Fri, 01 Mar 2024 18:08:24 +0000
Message-ID: <292144.rc1509366614@nixpkgs.nixlore.dev>
In-Reply-To: <292144.rc1508565667@nixpkgs.nixlore.dev>
References: <292144@nixpkgs.nixlore.dev> <292144.rc1508565667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292144#discussion_r1509366614
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyverno-chainsaw/package.nix b/pkgs/by-name/ky/kyverno-chainsaw/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildVersion=v${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildHash=${version}"
> +    "-X github.com/kyverno/chainsaw/pkg/version.BuildTime=1970-01-01_00:00:00"
> +  ];
> +
> +  meta = with lib; {

The `kyverno-chainsaw` package can be installed when `doCheck = false` is set, because the tests are **not** run, so that is "working". But the tests themselves are still broken within nixpkgs are not not "working."
