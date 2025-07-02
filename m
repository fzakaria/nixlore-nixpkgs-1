From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unicode-paracode: 2.9 -> 3.2.1, make it work with Python 3.13, add test
Date: Wed, 02 Jul 2025 11:56:36 +0000
Message-ID: <420887.rc2179866100@nixpkgs.nixlore.dev>
In-Reply-To: <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
References: <420887@nixpkgs.nixlore.dev> <420887.patch.71798e6078cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420887#discussion_r2179866100
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unicode-paracode/package.nix b/pkgs/by-name/un/unicode-paracode/package.nix
> @@ -9,31 +9,44 @@
> [...]
> +    $out/bin/unicode --help
> +    echo Testing: $out/bin/unicode --brief z
> +    diff -u <(echo z U+007A LATIN SMALL LETTER Z) <($out/bin/unicode --brief z 2>&1) && echo Success
> +
> +    runHook postCheck
> +  '';
> +
>    passthru.updateScript = gitUpdater {

Maybe remove the updateScript at all, as long as there are no tagged versions.
