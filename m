From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 02 Jun 2025 10:57:47 +0000
Message-ID: <394068.c2930048585@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2930048585
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I see, you're getting this error without the sandbox being enabled.
> 
> Could you send in what your `$NIX_SSL_CERT_FILE` is in your normal shell? Is it `/etc/nix/MyCompanyRootCertificateCombined.pem`?

```
$ echo $NIX_SSL_CERT_FILE
/Users/frath/.local/share/company-tool-certs/MyCompanyRootCertificateCombined.pem
``` 


> Does `/etc/nix/MyCompanyRootCertificateCombined.pem` actually exist on your system?

```
$ file /etc/nix/MyCompanyRootCertificateCombined.pem
/etc/nix/MyCompanyRootCertificateCombined.pem: symbolic link to /Users/frath/.local/share/company-tool-certs/MyCompanyRootCertificateCombined.pem
```

> Also what is `$NIX_SSL_CERT_FILE` in your nix build environment? To find out, try applying this patch to your local checkout of nixpkgs
> 
> ```diff
> diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> index ce015b099382..8d10475c3487 100644
> --- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
> +++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
> @@ -71,6 +71,11 @@ let
>        buildPhase = ''
>          runHook preBuild
> 
> +        echo $NIX_SSL_CERT_FILE
> +        cat $NIX_SSL_CERT_FILE
> +        echo "Read $NIX_SSL_CERT_FILE successfully"
> +        exit 1
> +
>          if [ -n "''${cargoRoot-}" ]; then
>            cd "$cargoRoot"
>          fi
> diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
> index cd6c6ebe79b9..445cd48d6aed 100644
> --- a/pkgs/by-name/md/mdbook/package.nix
> +++ b/pkgs/by-name/md/mdbook/package.nix
> @@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit pname version src;
>      allowGitDependencies = false;
> -    hash = "sha256-ASPRBAB+elJuyXpPQBm3WI97wD3mjoO1hw0fNHc+KAw=";
> +    hash = "";
>    };
> 
>    nativeBuildInputs = [ installShellFiles ];
> ```
> and try building mdbook with `nix-build -A mdbook`

Uhh, well, looks like that doesn't properly use the custom certificate?

```
$ nix-build -A mdbook
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
these 2 derivations will be built:
  /nix/store/q978yk1jgdvq9mvk3w176k9k1ky66nxb-source.drv
  /nix/store/hnmhryfxc0y8pv47vyf0w1lxr5ym5pnp-mdbook-0.4.50.drv
these 4 paths will be fetched (23.03 MiB download, 213.86 MiB unpacked):
  /nix/store/9kazfv9mlrk56mghh6cxfvrf7pl2k8c5-auditable-cargo-1.86.0
  /nix/store/v9kavzgzbym8adb6p7nxgid13jz76411-cargo-1.86.0
  /nix/store/rjxb9p81qrwa9p2m4sncx50cxp422k4y-mdbook-0.4.50-vendor
  /nix/store/sg9421abrr6af5kcg50gvyhlf11syhwv-rustc-wrapper-1.86.0
copying path '/nix/store/rjxb9p81qrwa9p2m4sncx50cxp422k4y-mdbook-0.4.50-vendor' from 'https://cache.nixos.org'...
copying path '/nix/store/sg9421abrr6af5kcg50gvyhlf11syhwv-rustc-wrapper-1.86.0' from 'https://cache.nixos.org'...
building '/nix/store/q978yk1jgdvq9mvk3w176k9k1ky66nxb-source.drv'...
copying path '/nix/store/v9kavzgzbym8adb6p7nxgid13jz76411-cargo-1.86.0' from 'https://cache.nixos.org'...

trying https://github.com/rust-lang/mdBook/archive/refs/tags/v0.4.50.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
copying path '/nix/store/9kazfv9mlrk56mghh6cxfvrf7pl2k8c5-auditable-cargo-1.86.0' from 'https://cache.nixos.org'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
Warning: left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
error checking the existence of https://tarballs.nixos.org/sha256/:
curl: (60) SSL certificate problem: self-signed certificate in certificate chain
More details here: https://curl.se/docs/sslcerts.html

curl failed to verify the legitimacy of the server and therefore could not
establish a secure connection to it. To learn more about this situation and
how to fix it, please visit the webpage mentioned above.
error: cannot download source from any mirror
error: builder for '/nix/store/q978yk1jgdvq9mvk3w176k9k1ky66nxb-source.drv' failed with exit code 1;
       last 25 log lines:
       > Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries
       > Warning: left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (60) SSL certificate problem: self-signed certificate in certificate chain
       > More details here: https://curl.se/docs/sslcerts.html
       >
       > curl failed to verify the legitimacy of the server and therefore could not
       > establish a secure connection to it. To learn more about this situation and
       > how to fix it, please visit the webpage mentioned above.
       > Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (60) SSL certificate problem: self-signed certificate in certificate chain
       > More details here: https://curl.se/docs/sslcerts.html
       >
       > curl failed to verify the legitimacy of the server and therefore could not
       > establish a secure connection to it. To learn more about this situation and
       > how to fix it, please visit the webpage mentioned above.
       > error checking the existence of https://tarballs.nixos.org/sha256/:
       > curl: (60) SSL certificate problem: self-signed certificate in certificate chain
       > More details here: https://curl.se/docs/sslcerts.html
       >
       > curl failed to verify the legitimacy of the server and therefore could not
       > establish a secure connection to it. To learn more about this situation and
       > how to fix it, please visit the webpage mentioned above.
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/q978yk1jgdvq9mvk3w176k9k1ky66nxb-source.drv'.
error: 1 dependencies of derivation '/nix/store/hnmhryfxc0y8pv47vyf0w1lxr5ym5pnp-mdbook-0.4.50.drv' failed to build
```

> Can it read it successfully? Is the path the same as in your config or your shell?

See above, errors out sadly :/

Thanks so much for your help already! 🙏
