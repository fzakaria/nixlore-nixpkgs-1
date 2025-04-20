From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmmp: 2.1.8 -> 2.2.4
Date: Sun, 20 Apr 2025 07:33:49 +0000
Message-ID: <400205.c2817042414@nixpkgs.nixlore.dev>
In-Reply-To: <400205@nixpkgs.nixlore.dev>
References: <400205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400205#issuecomment-2817042414
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently failing with below despite both jack2 and soxr being above the min version
> 
> ```
> qmmp> CMake Error in src/plugins/Output/jack/CMakeLists.txt:
> qmmp>   Imported target "PkgConfig::JACK" includes non-existent path
> qmmp>
> qmmp>     "/nix/store/a6cry6a81f57wkvllav2nz1whyawcwd4-soxr-0.1.3/include"
> qmmp>

Looks like it's picking up `nix-build -A sox.out` when it should use `nix-build -A sox.dev` (where /include is).

See how that has been solved before: `git grep -- "-D.*getDev .*include"`
