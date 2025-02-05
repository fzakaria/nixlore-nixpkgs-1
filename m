From: "heph2" <heph2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: init at 0.4.23-alpha
Date: Wed, 05 Feb 2025 13:13:43 +0000
Message-ID: <379376.rc1942924928@nixpkgs.nixlore.dev>
In-Reply-To: <379376.rc1942796346@nixpkgs.nixlore.dev>
References: <379376@nixpkgs.nixlore.dev> <379376.rc1942796346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379376#discussion_r1942924928
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  buildGoModule,
> +}:
> +
> +buildGoModule rec {
> +  pname = "plakar";
> +  version = "0.4.23-alpha";

i found this error while compiling the `0.4.24-alpha`
```
ror: builder for '/nix/store/2fh1q91l4q7bas3f01bbq5fa4njxi394-plakar-0.4.24-alpha.drv' failed with exit code 1;
       last 25 log lines:
       >    github.com/remyoudompheng/bigfft@v0.0.0-20230129092748-24d4a6f8daec: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >        github.com/ryszard/goskiplist@v0.0.0-20150312221310-2dfbae5fcf46: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >   github.com/stretchr/testify@v1.9.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >         go.omarpolo.com/ttlmap@v0.0.0-20231012080932-0154c95c7516: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >  go.shabbyrobe.org/gocovmerge@v0.0.0-20230507111327-fa4f82cfbf4d: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >    golang.org/x/crypto@v0.31.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >        golang.org/x/exp@v0.0.0-20231108232855-2478ac86f678: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >        golang.org/x/net@v0.33.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >   golang.org/x/sync@v0.10.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >  golang.org/x/sys@v0.28.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >   golang.org/x/term@v0.27.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >  golang.org/x/text@v0.21.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >  google.golang.org/protobuf@v1.34.2: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >         gopkg.in/yaml.v3@v3.0.1: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >    modernc.org/gc/v3@v3.0.0-20240107210532-573471604cb6: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >       modernc.org/libc@v1.55.3: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >   modernc.org/mathutil@v1.6.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >        modernc.org/memory@v1.8.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >  modernc.org/sqlite@v1.34.4: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >         modernc.org/strutil@v1.2.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >         modernc.org/token@v1.1.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
       >
       >  To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >         To sync the vendor directory, run:
       >             go mod vendor
       For full logs, run 'nix log /nix/store/2fh1q91l4q7bas3f01bbq5fa4njxi394-plakar-0.4.24-alpha.drv'.

```
