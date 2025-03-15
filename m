From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/profiles/base: support bcachefs
Date: Sat, 15 Mar 2025 19:53:45 +0000
Message-ID: <361461.rc1997270076@nixpkgs.nixlore.dev>
In-Reply-To: <361461@nixpkgs.nixlore.dev>
References: <361461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361461#discussion_r1997270076
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -66,6 +66,14 @@ with lib;
> [...]
> +    '' +
> +    # Upstream bug?
> +    # https://github.com/koverstreet/bcachefs-tools/issues/276
> +    optionalString (config.boot.supportedFilesystems.bcachefs or false) ''
> +
> +      If you use encrypted Bcachefs volume, you may need to run
> +      `keyctl link @u @s` or use `bcachefs unlock -k session`
> +      to have it unlocking successfully.

I think adding a message to the getty prompt is also not something we should do. There's an infinite number of little pieces of advice we could put here; why should bcachefs be the special one?

I think the `pam_keyinit.so` thing I mentioned before is the real solution here. https://github.com/NixOS/nixpkgs/issues/32279#issuecomment-2726962728

But frankly, the keyring thing is a completely separate issue from this PR and we should tackle it separately.
