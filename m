From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_sanitizer_api: add override
Date: Thu, 06 Feb 2025 20:42:26 +0000
Message-ID: <379695.c2640959316@nixpkgs.nixlore.dev>
In-Reply-To: <379695@nixpkgs.nixlore.dev>
References: <379695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379695#issuecomment-2640959316
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One caveat is that this seems to break e.g. with `nixgl`. I'm not sure I understand why, but overriding the driver in `LD_LIBRARY_PATH` (as nixgl does) results in failure to attach. E.g.:
```
$ compute-sanitizer ./memcheck_demo
<expected output>

$  nixGL compute-sanitizer ./memcheck_demo
...
========= Error: Target application terminated before first instrumented API call
```
