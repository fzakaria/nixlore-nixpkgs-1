From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Wed, 04 Dec 2024 22:47:57 +0000
Message-ID: <360893.c2518714397@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2518714397
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it turns out, the issue was caused by Nix' default hardening options (specifically [zerocallusedregs](https://nixos.org/manual/nixpkgs/stable/#zerocallusedregs))

- Updated to use LLVM 17 (latest version that should work with our ROCm (see [here](https://rocm.docs.amd.com/en/docs-6.2.0/compatibility/compatibility-matrix.html)), though I can't verify if this plays nice with CUDA and others as I am on AMD)
- Updated to use ROCm 6
- Fixed formatting
