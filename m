From: "sivizius" <sivizius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: hopper
Date: Wed, 06 Aug 2025 07:52:43 +0000
Message-ID: <396434.c3157909767@nixpkgs.nixlore.dev>
In-Reply-To: <396434@nixpkgs.nixlore.dev>
References: <396434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/396434#issuecomment-3157909767
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost fixed by https://github.com/NixOS/nixpkgs/pull/396436 …almost:

```shell
$ NIXPKGS_ALLOW_UNFREE=1 nix shell github:NixOS/nixpkgs/master#hopper --impure -L
Hopper-v4> trying https://www.hopperapp.com/downloader/hopperv4/Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz
Hopper-v4>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
Hopper-v4>                                  Dload  Upload   Total   Spent    Left  Speed
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
Hopper-v4> Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
Hopper-v4> Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
Hopper-v4> Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
Hopper-v4>   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
Hopper-v4> error checking the existence of https://tarballs.nixos.org//sha256-Z/Y+il5DTdssa2T0RDkDyco098o4JHKeLuwFUpJjgZ0=:
Hopper-v4> curl: (6) Could not resolve host: tarballs.nixos.org
Hopper-v4> error: cannot download Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz from any mirror
error: builder for '/nix/store/m1h71dl00blqkg5r9bs5vwhjdcf65j98-Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz.drv' failed with exit code 1;
       last 14 log lines:
       >
       > trying https://www.hopperapp.com/downloader/hopperv4/Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
       > Warning: Problem : timeout. Will retry in 1 second. 3 retries left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
       > Warning: Problem : timeout. Will retry in 2 seconds. 2 retries left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
       > Warning: Problem : timeout. Will retry in 4 seconds. 1 retry left.
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:09 --:--:--     0curl: (6) Could not resolve host: www.hopperapp.com
       > error checking the existence of https://tarballs.nixos.org//sha256-Z/Y+il5DTdssa2T0RDkDyco098o4JHKeLuwFUpJjgZ0=:
       > curl: (6) Could not resolve host: tarballs.nixos.org
       > error: cannot download Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz from any mirror
       For full logs, run 'nix log /nix/store/m1h71dl00blqkg5r9bs5vwhjdcf65j98-Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz.drv'.
error: 1 dependencies of derivation '/nix/store/d9ryaj0s5sddy3g4vzf45r24inm6n81r-hopper-5.18.0.drv' failed to build
[Failed with 1]
```

However, this worked:

```shell
$ curl \
  --user-agent "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/122.0.0.0 Safari/537.36" \
  --referer "https://www.hopperapp.com" \
  --output "Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz" \
  https://www.hopperapp.com/downloader/hopperv4/Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 21.9M  100 21.9M    0     0   718k      0  0:00:31  0:00:31 --:--:-- 1167k
$ sha256sum Hopper-v4-5.18.0-Linux-demo.pkg.tar.xz | cut -d ' ' -f 1 | xxd -r -p | base64
Z/Y+il5DTdssa2T0RDkDyco098o4JHKeLuwFUpJjgZ0=
# Which is the same as https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/hopper/default.nix#L27
```

These curl-options are the same as https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/analysis/hopper/default.nix#L21. 

So…waht?!
