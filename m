From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Mon, 18 Nov 2024 17:39:53 +0000
Message-ID: <325824.rc1847003975@nixpkgs.nixlore.dev>
In-Reply-To: <325824.rc1836965099@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.rc1836965099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1847003975
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +      owner = "ente-io";
> +      repo = "ente";
> +      sparseCheckout = [ "web" ];
> +      rev = "photos-v${finalAttrs.version}";
> +      fetchSubmodules = true;
> +      hash = "sha256-DqfUUXY79CndEqPT8TR4PasLtaSCtqZaV2kp10Vu4PQ=";
> +    }
> +    + "/web";

@doronbehar When using the pattern with sourceRoot as above, it fails to build. I changed it like this:
```
  src = fetchFromGitHub {
    owner = "ente-io";
    repo = "ente";
    sparseCheckout = [ "web" ];
    rev = "photos-v${finalAttrs.version}";
    hash = "sha256-vucWtu7abQYFDKStAAzE2ofG87AZD2vEdNmPMnpQyeg=";
  };

  sourceRoot = "${finalAttrs.src.name}/web";
```
And get the following error:

```

syntax: prefetch-yarn-deps [path to yarn.lock] [options]

Options:
  -h --help         Show this help
  -v --verbose      Verbose output
  --builder         Only perform the download to current directory, then exit
error: builder for '/nix/store/sgahsqi02jirhcmny9xhsqwid2g0n0is-offline.drv' failed with exit code 1;
       last 12 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       >
       > syntax: prefetch-yarn-deps [path to yarn.lock] [options]
       >
       > Options:
       >   -h --help         Show this help
       >   -v --verbose      Verbose output
       >   --builder         Only perform the download to current directory, then exit
       For full logs, run 'nix log /nix/store/sgahsqi02jirhcmny9xhsqwid2g0n0is-offline.drv'.
error: 1 dependencies of derivation '/nix/store/vc634i1h4cp0nrzbp1vyyphn20rw8jng-ente-web-0.9.16.drv' failed to build
```
