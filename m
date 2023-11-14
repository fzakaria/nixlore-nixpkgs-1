From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: keep unsupported attributes, mark unsupported, explain why
Date: Tue, 14 Nov 2023 16:50:02 +0000
Message-ID: <266475.c1810679324@nixpkgs.nixlore.dev>
In-Reply-To: <266475@nixpkgs.nixlore.dev>
References: <266475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266475#issuecomment-1810679324
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More pros of `broken = true` are that in addition to `.override`, you could also attempt the following:
```
❯ nix eval -f '<nixpkgs>' --argstr crossSystem aarch64-linux cudaPackages.cuda_compat.meta.name
...
❯ nix build -f '<nixpkgs>' --argstr crossSystem aarch64-linux cudaPackages.cuda_compat.src
...
```
