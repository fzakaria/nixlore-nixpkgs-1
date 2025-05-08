From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make-initrd-ng: fix file permissions
Date: Thu, 08 May 2025 14:25:54 +0000
Message-ID: <405190.c2863264430@nixpkgs.nixlore.dev>
In-Reply-To: <405190@nixpkgs.nixlore.dev>
References: <405190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405190#issuecomment-2863264430
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kuflierl The writability of files in initrd is fairly inconsequential. Stage 1 is considered trusted code, which is why initrd has to be verified in Secure Boot setups and basically everything runs as root anyway, so there's no untrusted code to gain privileges here. During exitrd, it can be more of a problem, but we've already mitigated against this by adding `mode=0700` to the tmpfs that it exists in.

Regardless, thanks @r-vdp for catching this. Let's skip the staging process that I would normally prefer for things that change all nixos tests to get this into unstable and 24.11 as fast as possible.
