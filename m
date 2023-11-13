From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Mon, 13 Nov 2023 18:11:07 +0000
Message-ID: <267247.c1808733462@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1808733462
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, no we do not want `addOpenGLRunpath` to know about `cuda_compat`. I thought we might, because it's a dependency for every cuda package, but there are other ways

What we really want is `buildInputs = optionals isJetson [ cuda_compat ]` in every package that uses CUDA, and we want to ensure that `cuda_compat` is loaded before the impurely deployed driver  (so maybe an explicit `--add-needed`). E.g. `propagatedBuildInputs = optionals isJetson [ cuda_compat ]` in the `setupCudaHook` would do something akin

Potential blockers:

- `addOpenGLRunpath` currently prepends instead of appending, thus it'll have higher priority unless we `--add-needed` by the absolute path, or add cuda_compat's runpath in the `postFixup`s, or change `addOpenGLRunpath`'s prioriy
- Many packages won't declare libcuda.so in DT_NEEDED, but will dlopen, which is how we might end up loading the wrong driver unless priorities are taken care of
  - Most, however, will first load one of the toolkit libraries, so if we just get priorities in those right, we'll be mostly fine
