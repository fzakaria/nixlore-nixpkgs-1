From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sat, 10 Jan 2026 11:54:26 +0000
Message-ID: <404864.c3732505734@nixpkgs.nixlore.dev>
In-Reply-To: <404864@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#issuecomment-3732505734
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skyb0rg007 I know it's been months but we haven't got around to it...

Basically a lot of the structs are used in the syscall ABI and so are defined in some uapi headers and have stable ABI, so they could just be grabbed from (essentially) `linuxHeaders`... but then we ran into other problems with this approach. Long story short it's harder than we thought
