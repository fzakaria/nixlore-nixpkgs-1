From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 11:33:41 +0000
Message-ID: <368440.c2563607811@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563607811
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on AVX of any kind is not fine as we generally target the generic x86_64 CPU target. Applications should opt to use AVX codepaths at runtime on CPUs that support them if they benefit from those but it should not be the fallback code path.

We will not have yet another ffmpeg variant.

@jopejoe1 could you patch out the dependency on AVX in lcevcdec for the time being?  
Otherwise we'll have to disable lcevcdec support by default in -full. Given that I've never heard of it, it's probably not very critical to have it by default and having -full function on all CPUs is much more important.
