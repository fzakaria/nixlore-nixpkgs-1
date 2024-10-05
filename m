From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-stage-1: Don't enable TPM2 on scripted stage 1
Date: Sat, 05 Oct 2024 09:14:57 +0000
Message-ID: <346547.c2394992038@nixpkgs.nixlore.dev>
In-Reply-To: <346547@nixpkgs.nixlore.dev>
References: <346547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346547#issuecomment-2394992038
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it actually fix that issue?  This just masks it. As soon as someone enables systemd-initrd on their RPI they'll run into it again. The real issue is that this conditional is wrong no?

```
lib.optional (
            !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)
          ) "tpm-crb";
```
