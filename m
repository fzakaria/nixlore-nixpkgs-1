From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfid: 0.2.8 -> 0.2.10
Date: Tue, 15 Jul 2025 15:28:26 +0000
Message-ID: <425378.rc2207839923@nixpkgs.nixlore.dev>
In-Reply-To: <425378.patch.eed9bd2ce2f9@nixpkgs.nixlore.dev>
References: <425378@nixpkgs.nixlore.dev> <425378.patch.eed9bd2ce2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425378#discussion_r2207839923
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdfid/package.nix b/pkgs/by-name/pd/pdfid/package.nix
> @@ -8,12 +8,14 @@
> [...]
> -    url = "https://didierstevens.com/files/software/pdfid_v0_2_8.zip";
> -    hash = "sha256-ZLyhBMF2KMX0c1oCvuSCjEjHTnm2gFhJtasaTD9Q1BI=";
> +    url = "https://didierstevens.com/files/software/pdfid_${
> +      builtins.replaceStrings [ "." ] [ "_" ] version
> +    }.zip";
> +    hash = "sha256-GxQOwIwCVaKEruFO+kxXciOiFcXtBO0vvCwb6683lGU=";
>      stripRoot = false;
>    };

Missing `v` in front of the major version number.

```
source> building '/nix/store/caq1xnxn357l9hrbj5n3livj3kq87l9q-source.drv'
source> 
source> trying https://didierstevens.com/files/software/pdfid_0_2_10.zip
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 1 second. 3 retries left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 2 seconds. 2 retries 
source> Warning: left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Will retry in 4 seconds. 1 retry left.
source>   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
