From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Thu, 14 Dec 2023 10:52:18 +0000
Message-ID: <273438.rc1426559371@nixpkgs.nixlore.dev>
In-Reply-To: <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1426559371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,24 +2,58 @@
> [...]
>    doCheck = false;
>    doInstallCheck = true;
>    installCheckPhase = ''
>      export HOME=$(mktemp -d)
>      echo checking the version print of pdfcpu
> -    $out/bin/pdfcpu version | grep ${version}
> +    $out/bin/pdfcpu version | grep -q 'pdfcpu: v${version}'
> +    $out/bin/pdfcpu version | grep -q "commit: $(cat COMMIT | dd bs=1 count=8 2>/dev/null) ($(cat SOURCE_DATE))"

I simplified this part a bit in a local checkout, and pushed something I tested. My version will potentially survive future changes to the format of `pdfcpu version`. I also didn't like the `dd` usage :) `cut -c1-8` is much simpler IMO.
