From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Don't enable TPM2 on scripted stage 1
Date: Sat, 05 Oct 2024 17:44:35 +0000
Message-ID: <346547.c2395129744@nixpkgs.nixlore.dev>
In-Reply-To: <346547@nixpkgs.nixlore.dev>
References: <346547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346547#issuecomment-2395129744
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I agree but the point of this PR is to revert to the old behavior. There isn't a reasonable fix for the issue. These kernel modules do exist in linux on aarch64, so we can't just gate on the architecture. It's just the RPi kernel that doesn't have them. We'd have to be able to detect what kernel modules are available at eval time.
