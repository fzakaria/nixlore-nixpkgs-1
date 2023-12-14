From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfcpu: 0.5.0 -> 0.6.0
Date: Thu, 14 Dec 2023 09:33:00 +0000
Message-ID: <273438.rc1426465033@nixpkgs.nixlore.dev>
In-Reply-To: <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
References: <273438@nixpkgs.nixlore.dev> <273438.patch.0f382f309295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273438#discussion_r1426465033
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pdfcpu/default.nix b/pkgs/applications/graphics/pdfcpu/default.nix
> @@ -2,24 +2,56 @@
> [...]
>    # No tests
>    doCheck = false;
>    doInstallCheck = true;
>    installCheckPhase = ''
>      export HOME=$(mktemp -d)
>      echo checking the version print of pdfcpu
> -    $out/bin/pdfcpu version | grep ${version}
> +    $out/bin/pdfcpu version | grep -Eo '^(pdfcpu: v${version}|commit: $(cat COMMIT) \($(cat SOURCE_DATE_EPOCH)\))'

IIRC the `|` regex operand means match 'either' of the pattern to the left and to the right. If so, that's not ideal, as it means the pattern could match due to the version, while the other pattern doesn't match. It's OK to simply run the `pdfcpu version | grep` 3 times, and match each of the strings in each run.
