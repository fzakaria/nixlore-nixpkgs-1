From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 14:37:39 +0000
Message-ID: <278410.rc1440526649@nixpkgs.nixlore.dev>
In-Reply-To: <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
References: <278410@nixpkgs.nixlore.dev> <278410.patch.58627fadbad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410#discussion_r1440526649
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/tests.nix b/pkgs/tools/typesetting/tectonic/tests.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # import the test files
> +    cp "${testfiles}"/* .
> +
> +    # tectonic caches in the $HOME directory, so set it to $PWD
> +    export HOME=$PWD
> +    tectonic -X compile ./test.tex
> +  '';
> +}

Hmm it's a bit overwhelming to generalise / abstract the `fixedOutputTest` for only a single test? Could you think of other tests that can be written with it? Also, what do you think of renaming the function to `networkRequiringTestPkg`?
