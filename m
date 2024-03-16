From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Support systemd initrd
Date: Sat, 16 Mar 2024 19:43:36 +0000
Message-ID: <291750.c2002103593@nixpkgs.nixlore.dev>
In-Reply-To: <291750@nixpkgs.nixlore.dev>
References: <291750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291750#issuecomment-2002103593
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur `depends` currently exclusively works for file systems mounted by scripted stage 1. File systems are toposorted by path and `depends` and then traversed by `stage-1-init.sh` in that order. But `depends` currently does nothing for systemd stage 1 or for stage 2, which is what the linked prs are about.
