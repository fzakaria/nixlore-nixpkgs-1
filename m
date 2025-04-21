From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] eztrace: 1.1-11 -> 2.1.1, fix build, adopt, otf2: fix cross
Date: Mon, 21 Apr 2025 21:00:08 +0000
Message-ID: <388855.rc2052991166@nixpkgs.nixlore.dev>
In-Reply-To: <388855.rc2052969741@nixpkgs.nixlore.dev>
References: <388855@nixpkgs.nixlore.dev> <388855.rc2052969741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388855#discussion_r2052991166
X-GitHub-Login: xokdvium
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

> I would patch the version because versionCheckHook also ensures that binary is installed correctly and runs,

Makes sense, done.
