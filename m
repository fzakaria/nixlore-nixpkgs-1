From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/grub: add new implementation of `install-grub.pl`
Date: Wed, 04 Dec 2024 17:10:03 +0000
Message-ID: <317026.rc1869963861@nixpkgs.nixlore.dev>
In-Reply-To: <317026.rc1866869022@nixpkgs.nixlore.dev>
References: <317026@nixpkgs.nixlore.dev> <317026.rc1866869022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317026#discussion_r1869963861
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/install-grub-ng/src/builder/entries.rs b/pkgs/by-name/in/install-grub-ng/src/builder/entries.rs
> @@ -0,0 +1,401 @@
> [...]
> +        let initrd_dir = self.copy_to_kernels_dir(&initrd_dir)?;
> +
> +        // Include second initrd with secrets
> +        let secrets_dir = self
> +            .append_initrd_secrets(name, path, current)?
> +            .unwrap_or_default();
> +
> +        // FIXME: $confName

It seems to date back to https://github.com/NixOS/nixpkgs/commit/f07f221f0ee46e64bb8a51e04dec6bade8645cfa. I say we just remove it. If it still makes sense, I'm sure we'll figure it out again at some point, no use keeping a 12 year old FIXME no one understands :stuck_out_tongue:
