From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: re-add ZFS to release-combined
Date: Tue, 24 Oct 2023 15:34:32 +0000
Message-ID: <263159.rc1370419586@nixpkgs.nixlore.dev>
In-Reply-To: <263159.rc1370412635@nixpkgs.nixlore.dev>
References: <263159@nixpkgs.nixlore.dev> <263159.rc1370412635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1370419586
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -97,6 +97,7 @@ in rec {
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simpleUefiSystemdBoot")
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.simple")
>          (onSystems ["x86_64-linux"] "nixos.tests.installer.swraid")
> +        (onSystems ["x86_64-linux"] "nixos.tests.installer.zfsroot")

@RaitoBezarius Two reasons. 1) The other installer tests in this list are only x86. 2) aarch64-linux installer tests [are useless no-ops](https://github.com/NixOS/nixpkgs/blob/d0d6219c4299b505ee0b66bf68400c56edad8449/nixos/tests/installer.nix#L79-L81) unless they use EFI.
