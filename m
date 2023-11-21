From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Interaction between the accelerator back-end (CUDA and ROCm) support flags
Date: Tue, 21 Nov 2023 20:59:49 +0000
Message-ID: <268919.c1821671534@nixpkgs.nixlore.dev>
In-Reply-To: <268919@nixpkgs.nixlore.dev>
References: <268919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268919#issuecomment-1821671534
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lists sound good! There's a natural designation for the CPU-only builds, and a representation for "enable both backends".

RE: `config.gpuBackends`, set types

This actually leads us back to the `config.accelerators.{cuda,rocm}` question. We might actually prefer lists over sets, with the order representing priority! E.g. `import nixpkgs { config.accelerators.enabledBackends = [ "rocm" "cuda" ]; }` could mean "enable rocm in every package that supports it, and build cuda too if that's possible"
