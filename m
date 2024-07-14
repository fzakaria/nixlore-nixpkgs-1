From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Sun, 14 Jul 2024 02:19:06 +0000
Message-ID: <307068.rc1676996904@nixpkgs.nixlore.dev>
In-Reply-To: <307068.rc1676928720@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev> <307068.rc1676928720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#discussion_r1676996904
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -226,6 +230,19 @@ stdenv.mkDerivation (finalAttrs: {
>      ./0015-tpm2_context_init-fix-driver-name-checking.patch
>      ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
>      ./0017-meson.build-do-not-create-systemdstatedir.patch
> +
> +    # https://github.com/systemd/systemd/pull/33258
> +    # Remove after 256.3

IIUC, they don't do backports the way we do with nixpkgs. The PR does have the `needs-stable-backport` label, which means it *should* just end up pushed to the 256 branch before the next release (although it didn't before 256.2, but those were only days apart)
