From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smtp4dev: init at 3.3.4
Date: Wed, 25 Sep 2024 19:49:45 +0000
Message-ID: <301010.rc1775912827@nixpkgs.nixlore.dev>
In-Reply-To: <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
References: <301010@nixpkgs.nixlore.dev> <301010.patch.eacaf543eabf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301010#discussion_r1775912827
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smtp4dev/package.nix b/pkgs/by-name/sm/smtp4dev/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  dotnetCorePackages,
> +}:
> +let
> +  version = "3.3.4";
> +  src = fetchFromGitHub {
> +    owner = "rnwood";
> +    repo = "smtp4dev";
> +    rev = "ref/tags/${version}";

```suggestion
    rev = "refs/tags/${version}";
```

Without this I get a 404 when downloading the source:
```
error: builder for '/nix/store/8sfq45bnid91nk1i546h7m7gzhlnj937-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/rnwood/smtp4dev/archive/ref/tags/3.3.4.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/8sfq45bnid91nk1i546h7m7gzhlnj937-source.drv'.
error: 1 dependencies of derivation '/nix/store/6znyavj7gzrix98xa5s3qpjans2ymva4-smtp4dev-3.3.4.drv' failed to build
```
