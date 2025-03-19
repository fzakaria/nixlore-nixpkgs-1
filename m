From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: conditionally leave out some upstream units
Date: Wed, 19 Mar 2025 05:50:49 +0000
Message-ID: <374214.c2735409531@nixpkgs.nixlore.dev>
In-Reply-To: <374214@nixpkgs.nixlore.dev>
References: <374214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374214#issuecomment-2735409531
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, no, that's wrong. There are parts of systemd that use the TPM2 without requiring boot loader stuff, like systemd-creds. So an assertion in the package expression is wrong.

Regardless, it still seems like we need to add `withOpenSSL` to these checks, right? Maybe we could add an extra passthru like `withTpm2Units = withTpm2Tss && withBootloader && withOpenSSL` or something.
