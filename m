From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ananicy-cpp service failure on hardened kernel
Date: Tue, 16 Jul 2024 16:08:46 +0000
Message-ID: <327382.c2231317292@nixpkgs.nixlore.dev>
In-Reply-To: <327382@nixpkgs.nixlore.dev>
References: <327382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327382#issuecomment-2231317292
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, works fine with default `pkgs.linuxPackages_hardened`.

I think it's possible to build with netlink instead of bpf. Maybe this would work on hardened? ~~But I don't know cmake to well, I'm not sure how to change this flag?~~ nvm, it's `-DUSE_BPF_PROC_IMPL=OFF`
https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/097d79fd14607d3bce1021aa8b08a49c82c3222d/CMakeLists.txt#L192-200
