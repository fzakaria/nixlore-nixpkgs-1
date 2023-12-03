From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.setupCudaHook: propagate deps and the hook
Date: Sun, 03 Dec 2023 02:49:57 +0000
Message-ID: <271078.c1837316907@nixpkgs.nixlore.dev>
In-Reply-To: <271078@nixpkgs.nixlore.dev>
References: <271078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271078#issuecomment-1837316907
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back to ~6G:

```
❯ nix build --impure --expr 'with (import ./. { config = { cudaSupport = true; cudaCapabilities = [ "8.6" ]; allowUnfree = true; }; }); python3.withPackages (ps: with ps; [ torch torchvision torchaudio torch.cxxdev ])' --print-out-paths | xargs nix path-info --closure-size --human-readable
/nix/store/mf3cy3la3d8ywa0yjpgf4bf20g8hp7cd-python3-3.11.6-env     6.1G
```
