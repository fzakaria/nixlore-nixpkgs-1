From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdf: 0.2.0 -> 0.3.0
Date: Thu, 05 Jun 2025 15:46:43 +0000
Message-ID: <413528.c2945053883@nixpkgs.nixlore.dev>
In-Reply-To: <413528@nixpkgs.nixlore.dev>
References: <413528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413528#issuecomment-2945053883
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I've gone back and built the package on both platforms. A couple of suggestions:

- adding `rustPlatform.bindgenHook` is needed to fix the build on linux (tested on x86_64-linux, aarch64-linux, aarch64-darwin) but does not break the darwin build (tested on aarch64-darwin)
-  `poppler` is no longer needed as noted by emaryn
- could we change the comment for `doCheck` to say the tests depend on `cpuprofiler`? There technically are tests in the `benches` tdf directory, but these will not build because they depend on `cpuprofiler`, which doesn't seem to be in nixpkgs afaict.

@emaryn (sorry for ping!) if you remember, in [your PR a few months ago](https://github.com/NixOS/nixpkgs/pull/386448/files)  was there a reason to set env variables and add clang to buildInputs instead of adding rustPlatform.bindgenHook to buildInputs?
