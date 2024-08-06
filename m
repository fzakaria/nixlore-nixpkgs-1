From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-tmpfiles: add initrd support
Date: Tue, 06 Aug 2024 15:11:59 +0000
Message-ID: <307528.c2271535437@nixpkgs.nixlore.dev>
In-Reply-To: <307528@nixpkgs.nixlore.dev>
References: <307528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307528#issuecomment-2271535437
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco thanks for your input, I wasn't aware of that use case for tmpfiles so early in initrd.
The updated changes should reflect your proposed approach with two complementing services:
* the upstream default, now altered to exclude `/sysroot`
* a new service that is a slight variation of the default, only operating under `/sysroot` and ordered between `initrd-fs.target` and activation
 
with both services consuming the same configuration, rendered from `boot.initrd.systemd.tmpfiles.settings`.
