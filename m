From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: re-add ZFS to release-combined
Date: Wed, 25 Oct 2023 19:43:51 +0000
Message-ID: <263159.rc1372250732@nixpkgs.nixlore.dev>
In-Reply-To: <263159.rc1370412635@nixpkgs.nixlore.dev>
References: <263159@nixpkgs.nixlore.dev> <263159.rc1370412635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263159#discussion_r1372250732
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

@RaitoBezarius Seems odd to single out ZFS. We *always* do the useless no-op thing for non-EFI installer tests on aarch64. I'd rather not hold up this PR based on development goals that need questions to be answered.
