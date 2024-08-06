From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ebpf-exporter: init at 2.4.2 and add module
Date: Tue, 06 Aug 2024 02:53:44 +0000
Message-ID: <301253.r2220177387@nixpkgs.nixlore.dev>
In-Reply-To: <301253@nixpkgs.nixlore.dev>
References: <301253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301253#pullrequestreview-2220177387
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can't build on latest nixpkgs since #316761 get merged.
```
clang: error: unsupported option '-fzero-call-used-regs=used-gpr' for target 'bpf'
```
`zerocallusedregs` is not available for bpf target
It should be disabled by adding `hardeningDisable = [ "zerocallusedregs" ];`
