From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 22:40:34 +0000
Message-ID: <272563.rc1419735572@nixpkgs.nixlore.dev>
In-Reply-To: <272563.rc1418932299@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev> <272563.rc1418932299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1419735572
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -46,14 +54,26 @@ let
> [...]
> +      giflib
> +      libjpeg
> +      libpng
> +      librsvg
> +      pango
> +      pkg-config
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      mupdf

Looks like this is actually an error with the `img2pdf` python package building on aarch64-darwin...

Here's what I get on my machine:
```console
$ nix build path:(pwd)#python311Packages.img2pdf
error: builder for '/nix/store/9zks1lvjp7vb573bc7977x1dfhwnpk0i-python3.11-img2pdf-0.5.1.drv' failed with exit code 2;
       last 10 log lines:
       > /nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/lib/python3.11/subprocess.py:466: in check_output
       >     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
       > /nix/store/ai4hd8f1xhr0rfjdr17bxx1rwi42sx97-python3-3.11.6/lib/python3.11/subprocess.py:571: in run
       >     raise CalledProcessError(retcode, process.args,
       > E   subprocess.CalledProcessError: Command '['mutool', '-v']' died with <Signals.SIGABRT: 6>.
       > =========================== short test summary info ============================
       > ERROR src/img2pdf_test.py - subprocess.CalledProcessError: Command '['mutool', '-v']' died with <Signal...
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > =============================== 1 error in 5.12s ===============================
       > /nix/store/2a1pjx5crgygz7wbvl1lmp49n6apfp8r-stdenv-darwin/setup: line 1568: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/9zks1lvjp7vb573bc7977x1dfhwnpk0i-python3.11-img2pdf-0.5.1.drv'.
```
