From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Numba: no cuda support detected?
Date: Tue, 17 Dec 2024 06:55:35 +0000
Message-ID: <365262.c2547641956@nixpkgs.nixlore.dev>
In-Reply-To: <365262@nixpkgs.nixlore.dev>
References: <365262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365262#issuecomment-2547641956
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the patch file we have vendored, it looks like Numba expects everything to exist in a single directory. If that's the case, that won't work with our packages which use splayed outputs.

To work around that, I suggest using `symlinkJoin` to create a derivation with all of the relevant CUDA libraries in a single output. From what I can see from a quick look at the runtime failure, that would be something like

```nix
symlinkJoin {
  name = "cudatoolkit";
  paths = with cudaPackages; [ cuda_nvcc cuda_nvrtc cuda_cudart ];
}
```

I may be forgetting a library :l

Give that a try and let me know how that works.

EDIT: Depending on how `symlinkJoin` is implemented, you may need to include the result of both `getDev` and `getLib` on each of those (and probably `getBin` on `cuda_nvcc` as well).
