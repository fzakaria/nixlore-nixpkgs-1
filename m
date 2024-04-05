From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_7: init at 7.0
Date: Fri, 05 Apr 2024 21:43:57 +0000
Message-ID: <301855.c2040668885@nixpkgs.nixlore.dev>
In-Reply-To: <301855@nixpkgs.nixlore.dev>
References: <301855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301855#issuecomment-2040668885
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu when trying to build your branch, I get a hash mismatch for the patch:
```console
[user@system] $ nix shell -L -v github:Atemu/nixpkgs/update/ffmpeg#ffmpeg_7
...
fate_avoid_dependency_on_samples> trying https://git.videolan.org/?p=ffmpeg.git;a=patch;h=7b7b7819bd21cc92ac07f6696b0e7f26fa8f9834
fate_avoid_dependency_on_samples>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
fate_avoid_dependency_on_samples>                                  Dload  Upload   Total   Spent    Left  Speed
fate_avoid_dependency_on_samples> 100 31379    0 31379    0     0  73275      0 --:--:-- --:--:-- --:--:-- 73144
error: hash mismatch in fixed-output derivation '/nix/store/kbg9gqv2cmf00h4r0sr5jlg90nx8c8p6-fate_avoid_dependency_on_samples.drv':
         specified: sha256-jS0UAysM1DoWVLoGAgGqBLSvxa6Ah/z2wmA6CvX/iuk=
            got:    sha256-TKI289XqtG86Sj9s7mVYvmkjAuRXeK+2cYYEDkg6u6I=
error: 1 dependencies of derivation '/nix/store/1kzxzyygrmzyy0h5kh3nim5a6jc9rip2-ffmpeg-7.0.drv' failed to build
```
