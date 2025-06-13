From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s-search: init at 0.7.2
Date: Fri, 13 Jun 2025 16:16:35 +0000
Message-ID: <416090.rc2145455585@nixpkgs.nixlore.dev>
In-Reply-To: <416090.rc2144939739@nixpkgs.nixlore.dev>
References: <416090@nixpkgs.nixlore.dev> <416090.rc2144939739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416090#discussion_r2145455585
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s-/s-search/package.nix b/pkgs/by-name/s-/s-search/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  passthru = {
> +    # `versionCheckHook` fails due to the program requires `sh` to be available in `PATH`

Adding `bash` to `nativeInstallCheckInputs` didn’t work due to the clean environment, so I opted to use `passthru.tests.version`, as suggested in [the docs](https://github.com/NixOS/nixpkgs/blob/31a0f60d6b65ced1ce0abf64d52639bb42569279/doc/hooks/versionCheckHook.section.md?plain=1#L39)

```console
Executing versionCheckPhase
Did not find version 0.7.1 in the output of the command /nix/store/ji1if0lb06vpy1qcldqsgsawj29ihxmq-s-search-0.7.1/bin/s --help
[Error] Failed to load configuration: exec: "sh": executable file not found in $PATH
Did not find version 0.7.1 in the output of the command /nix/store/ji1if0lb06vpy1qcldqsgsawj29ihxmq-s-search-0.7.1/bin/s --version
[Error] Failed to load configuration: exec: "sh": executable file not found in $PATH
```

As for the `sh` dependency, I suspect it’s already provided by `stdenv`, since both the version check and Go tests are working.
