From: "greg-compass" <greg-compass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `Libsystem`: `tar -xzf $downloadedFile` fails because file has been moved to `$renamed`
Date: Fri, 22 Mar 2024 16:02:29 +0000
Message-ID: <297765.c2015411316@nixpkgs.nixlore.dev>
In-Reply-To: <297765@nixpkgs.nixlore.dev>
References: <297765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297765#issuecomment-2015411316
X-GitHub-Login: greg-compass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Command to recreate the error

```
gregory.hellings@C02G48H8MD6R nixpkgs % nix build ".#stdenv.libc" --option build-use-substitutes false 
error: builder for '/nix/store/calmfv1sg1swhf6cyj7zmnqy49b6dpb2-source.drv' failed with exit code 2;
       last 7 log lines:
       >
       > trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > 100 12.5M    0 12.5M    0     0  5511k      0 --:--:--  0:00:02 --:--:-- 7206k
       > unpacking source archive /private/tmp/nix-build-source.drv-0/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
       For full logs, run 'nix-store -l /nix/store/calmfv1sg1swhf6cyj7zmnqy49b6dpb2-source.drv'.
error (ignored): error: cannot unlink '/private/tmp/nix-build-libutil-47.30.1.drv-0/libutil-libutil-47.30.1': Directory not empty
error: 1 dependencies of derivation '/nix/store/v24b4fq1l1q7jd1i5yfv1b0b72bymf4a-Libsystem-1238.60.2.drv' failed to build
```
