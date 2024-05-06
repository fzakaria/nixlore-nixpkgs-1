From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mdtraj: fix runtime error and support python3.12
Date: Mon, 06 May 2024 12:08:51 +0000
Message-ID: <309076.c2095866735@nixpkgs.nixlore.dev>
In-Reply-To: <309076@nixpkgs.nixlore.dev>
References: <309076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309076#issuecomment-2095866735
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I have a problem with SIMD. For some reason, only Python 3.12 cannot detect it. But I'm able to build on Debian without any problems.
> 
> Is it correct that this patch is meant to allow the build to pass without SIMD, and not to enable it? I think it would be better to accept this patch now, merge this PR, and postpone the SIMD issue.
> 
> ```
> mdtraj> Attempting to autodetect OpenMP support... Did not detect OpenMP support
> mdtraj> Attempting to autodetect SSE2   support... Did not detect SSE2 support
> mdtraj> Attempting to autodetect SSE3   support... Did not detect SSE3 support
> mdtraj> Attempting to autodetect SSE4.1 support... Did not detect SSE4.1 support
> mdtraj> Attempting to autodetect NEON   support... Did not detect NEON support
> ```

Yes, this patch allows the build to pass without SSE. This is also an upstream bug since the sse intrinsics do not get deactivated if the compiler SSE detection fails.
I agree, that we can fix the actual SSE detection issue later. You can add the patch to the PR to unbreak the python 3.12 build.
