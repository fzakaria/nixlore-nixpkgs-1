From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai-whipser: Add rocm support flag
Date: Sat, 11 Nov 2023 05:07:00 +0000
Message-ID: <264007.c1806690050@nixpkgs.nixlore.dev>
In-Reply-To: <264007@nixpkgs.nixlore.dev>
References: <264007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264007#issuecomment-1806690050
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest just having ``torch`` in the arguments and having an override for the cuda/rocm variants in python-packages, like we do with torch.
```nix
{
  openai-whisper-cuda = openai-whisper.override {
    cudaSupport = true;
    rocmSupport = false;
    torch = torchWithCuda;
  };

  openai-whisper-rocm = openai-whisper.override {
    cudaSupport = false;
    rocmSupport = true;
    torch = torchWithRocm;
  };
}
```
