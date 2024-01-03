From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic: add online passthru.tests.biber-compatibility
Date: Wed, 03 Jan 2024 14:55:55 +0000
Message-ID: <278410.rc1440547522@nixpkgs.nixlore.dev>
In-Reply-To: <278410.rc1440526649@nixpkgs.nixlore.dev>
References: <278410@nixpkgs.nixlore.dev> <278410.rc1440526649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278410#discussion_r1440547522
X-GitHub-Login: bryango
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

Ah yes, originally I have [another test](https://github.com/bryango/nixpkgs/pull/1/files#diff-eb5d22cc6847ae071546664b6a5705c1f1f3693ea044da422b6aafcb7b824984R79-R82) which depends on the `--web-bundle` patch upstream, basically,
```nix
  workspace = fixedOutputTest "tectonic-workspace-test" ''
    tectonic -X new
    cat Tectonic.toml | grep "${tectonic.bundle.url}"
  '';
```
where `tectonic.bundle.url` is the locked `--web-bundle` URL. That side of the project is not matured yet, so in the end I decide to leave it out for a future PR. That is the reason for this seemingly unnecessary abstraction!

> Also, what do you think of renaming the function to `networkRequiringTestPkg`?

Good idea, will fix soon! **Update:** fixed!
