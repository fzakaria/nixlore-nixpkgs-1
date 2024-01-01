From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: update oomd configuration
Date: Mon, 01 Jan 2024 21:33:49 +0000
Message-ID: <273921.rc1439087516@nixpkgs.nixlore.dev>
In-Reply-To: <273921.patch.5e57448d4fc2@nixpkgs.nixlore.dev>
References: <273921@nixpkgs.nixlore.dev> <273921.patch.5e57448d4fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273921#discussion_r1439087516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -41,6 +41,17 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
> [...]
> +  - Raise ManagedOOMMemoryPressureLimit from 50% to 80%. This should make systemd-oomd kill things less often, and fix issues like [this](https://pagure.io/fedora-workstation/issue/358).
> +    Reference: [commit](https://src.fedoraproject.org/rpms/systemd/c/806c95e1c70af18f81d499b24cd7acfa4c36ffd6?branch=806c95e1c70af18f81d499b24cd7acfa4c36ffd6)
> +
> +  - Remove swap policy. This helps prevent killing processes when user's swap is small.
> +
> +  - Expand the memory pressure policy to system.slice, user-.slice, and all user owned slices. Reference: [commit](https://src.fedoraproject.org/rpms/systemd/c/7665e1796f915dedbf8e014f0a78f4f576d609bb)
> +
> +  - `systemd.oomd.enableUserServices` is renamed to `systemd.oomd.enableUserSlices`.

When we mention a rename here, why is mkRemovedOptionModule used below? 

Fix in #278147
