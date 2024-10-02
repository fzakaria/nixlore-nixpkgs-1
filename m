From: "b2ag" <b2ag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make nixos-firewall-tool dependency configurable
Date: Wed, 02 Oct 2024 06:16:40 +0000
Message-ID: <345861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345861
X-GitHub-Login: b2ag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The nixos/firewall for iptables depends on nixos-firewall-tool. Not by default as commit linked below says, but mandatory as it's not possible/recommended to remove packages from systemPackages. 

Doesn't sound like a big deal until you need to cross-compile two extra versions of LLVM because of that. I didn't even new this tool existed before tracking down exzessiv LLVM compile times. I'm good with using iptables directly. 

## Feature request

Make nixos-firewall-tool dependency configurable for nixos/firewall for iptables.

## Technical details

https://github.com/NixOS/nixpkgs/commit/fa9cdc83ab2a284aeaeebbeef89ec0d7eda17943

It's not obvious to me why it depends on LLVM in this way, but it's something like ShellCheck -> two versions of ghc -> two versions of LLVM.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345861
