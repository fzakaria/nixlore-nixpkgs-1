From: "Vanadium5000" <Vanadium5000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar-lyric: init at 0.10.0
Date: Thu, 03 Jul 2025 15:48:51 +0000
Message-ID: <422096.rc2183137451@nixpkgs.nixlore.dev>
In-Reply-To: <422096.rc2183134557@nixpkgs.nixlore.dev>
References: <422096@nixpkgs.nixlore.dev> <422096.rc2183134557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422096#discussion_r2183137451
X-GitHub-Login: Vanadium5000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/waybar-lyric/package.nix b/pkgs/by-name/wa/waybar-lyric/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-glY0W/fB57pYrAhIxYSnkJBmqeN6vy0cwrS71CnKeK4=";
> +  };
> +
> +  vendorHash = "sha256-DBtSC+ePl6dvHqB10FyeojnYoT3mmsWAnbs/lZLibl8=";
> +
> +  # Disable tests
> +  # Tests fail with error "ERROR Failed to create cache directory", although program works as intended

I don't think I can, but you could try
```
error: builder for '/nix/store/ndaz02g3xb1fm56c1kn6rnbv3grlfm0k-waybar-lyric-0.10.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > Running phase: checkPhase
       > 2025/07/03 15:47:22 ERROR Failed to create cache directory
       > --- FAIL: TestParseLyrics (0.00s)
       >     --- FAIL: TestParseLyrics/Empty_file (0.00s)
       >         parse_test.go:198: ParseLyrics() succeeded unexpectedly
       >     --- FAIL: TestParseLyrics/Single_valid_line (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {15s Hello world}], want [{15s Hello world}]
       >     --- FAIL: TestParseLyrics/Multiple_valid_lines (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {5s First line} {10.5s Second line} {1m30.75s Third line}], want [{5s First line} {10.5s Second line} {1m30.75s Third line}]
       >     --- FAIL: TestParseLyrics/Skip_empty_lines (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {5s First line} {10.5s Second line}], want [{5s First line} {10.5s Second line}]
       >     --- FAIL: TestParseLyrics/Skip_invalid_format_lines (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {5s First line} {10.5s Second line}], want [{5s First line} {10.5s Second line}]
       >     --- FAIL: TestParseLyrics/Skip_invalid_timestamp (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {5s First line} {10.5s Second line}], want [{5s First line} {10.5s Second line}]
       >     --- FAIL: TestParseLyrics/Handles_whitespace_in_text (0.00s)
       >         parse_test.go:202: ParseLyrics() = [{0s } {5s Text with spaces}], want [{5s Text with spaces}]
       > FAIL
       > FAIL  github.com/Nadim147c/waybar-lyric       0.004s
       > FAIL
       For full logs, run:
         nix log /nix/store/ndaz02g3xb1fm56c1kn6rnbv3grlfm0k-waybar-lyric-0.10.0.drv
    ```
