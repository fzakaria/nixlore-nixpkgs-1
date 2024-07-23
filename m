From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: step-cli
Date: Tue, 23 Jul 2024 08:56:54 +0000
Message-ID: <329329.c2244643142@nixpkgs.nixlore.dev>
In-Reply-To: <329329@nixpkgs.nixlore.dev>
References: <329329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329329#issuecomment-2244643142
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg on `x86_64-darwin` failed with same error on hash mismatch around 5 hours ago:

x86_64-darwin
finished 2024-07-23T03:50:19Z
https://github.com/NixOS/nixpkgs/pull/329088/checks?check_run_id=27783490281
https://logs.ofborg.org/?attempt_id=d9e2fa24-8e59-40d4-b0dd-f81ce42d8511&key=nixos%2Fnixpkgs.329088

```text
trying https://github.com/smallstep/cli/archive/refs/tags/v0.27.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1603k    0 1603k    0     0   975k      0 --:--:--  0:00:01 --:--:-- 1759k
evaling implicit 'postFetch' string hook
unpacking source archive /private/tmp/nix-build-source.drv-0/v0.27.2.tar.gz
calling 'unpackCmd' function hook '_defaultUnpack' /private/tmp/nix-build-source.drv-0/v0.27.2.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/dv9dddzcl0v6i3f0b9ys40z00s8mbfj5-source.drv':
         specified: sha256-lM42KlTgOch6AwQIzvjQNH1wVfFikVI9rVgH2/2KyJE=
            got:    sha256-9w7rUtlLa1kl9oVboWZWj4eoZh+pPdGsEEQDWYdEMns=
error: 1 dependencies of derivation '/nix/store/h4s1scjk03wfdi0x93a3n261p7l5gn33-step-cli-0.27.2-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/mmf7zv9s8qbd3crfalsn3iqpwagd3izi-step-cli-0.27.2.drv' failed to build
```

Other two were successful, but they finished much earlier:

x86_64-linux
finished 2024-07-22T08:16:54Z
https://github.com/NixOS/nixpkgs/pull/329088/checks?check_run_id=27736447549
https://logs.ofborg.org/?attempt_id=ebe393d4-30b0-4da3-b634-b532f3600094&key=nixos%2Fnixpkgs.329088

aarch64-linux
finished 2024-07-22T08:17:43Z
https://github.com/NixOS/nixpkgs/pull/329088/checks?check_run_id=27736483843
https://logs.ofborg.org/?attempt_id=5293a8c7-c980-4bab-a8a5-7bbc699ee0e3&key=nixos%2Fnixpkgs.329088
