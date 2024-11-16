From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sat, 16 Nov 2024 21:14:45 +0000
Message-ID: <354969.r2440788687@nixpkgs.nixlore.dev>
In-Reply-To: <354969@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#pullrequestreview-2440788687
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides `ollama-rocm` being broken, everything else looks good, as far as I can tell.

I think it would be best to wait a few days to see if a fix for `ollama-rocm` is found, but if this PR is merged before `ollama-rocm` is fixed, `ollama-rocm` should be marked as broken before merging.

``` diff
  meta = {
    description =
      "Get up and running with large language models locally"
      + lib.optionalString rocmRequested ", using ROCm for AMD GPU acceleration"
      + lib.optionalString cudaRequested ", using CUDA for NVIDIA GPU acceleration";
    homepage = "https://github.com/ollama/ollama";
    changelog = "https://github.com/ollama/ollama/releases/tag/v${version}";
    license = licenses.mit;
+   broken = rocmRequested;
    platforms = if (rocmRequested || cudaRequested) then platforms.linux else platforms.unix;
    mainProgram = "ollama";
```
