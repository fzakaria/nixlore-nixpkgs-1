From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Mon, 21 Apr 2025 20:53:39 +0000
Message-ID: <388855.rc2052984455@nixpkgs.nixlore.dev>
In-Reply-To: <388855.rc2052969741@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.rc2052969741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2052984455
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ez/eztrace/package.nix b/pkgs/by-name/ez/eztrace/package.nix
> @@ -2,43 +2,91 @@
> [...]
> +  nativeCheckInputs = [
> +    otf2 # `otf2-print` needed by compiler_instrumentation_tests,pthread_tests,posixio_tests
> +  ];
> +
> +  postInstall = ''
> +    moveToOutput bin/eztrace_create_plugin "$dev"
> +  '';
> +

> Sorry, I might be misunderstanding something. What's the purpose of enabling `nix-update-script`, if it doesn't do the right thing here ([#388855 (comment)](https://github.com/NixOS/nixpkgs/pull/388855#issuecomment-2816327760))? 

Oops forgot about that issue.

> Also the same goes for `versionCheckHook`. The version we are packaging `2.1.1` reports as being `2.1.0` (defined [here](https://gitlab.com/eztrace/eztrace/-/blob/2.1.1/CMakeLists.txt?ref_type=tags#L3)), so the hook would have to be disabled either way. I suppose we could patch the sources to report the correct version, but that sort of defeats the purpose of the hook. Do you think that would be worthwhile?

I would patch the version because `versionCheckHook` also ensures that binary is installed correctly and runs, but you don't have to.
