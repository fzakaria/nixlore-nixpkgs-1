From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apt-mirror: init at 0.5.4
Date: Wed, 03 Jan 2024 00:35:05 +0000
Message-ID: <278162.rc1439980158@nixpkgs.nixlore.dev>
In-Reply-To: <278162.rc1439305850@nixpkgs.nixlore.dev>
References: <278162@nixpkgs.nixlore.dev> <278162.rc1439305850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278162#discussion_r1439980158
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool that provides the ability to mirror any parts of apt sources";
> +    homepage = "https://github.com/apt-mirror/apt-mirror";
> +    changelog = "https://github.com/apt-mirror/apt-mirror/blob/${src.rev}/CHANGELOG";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ ];

I understand that the meta.maintainers of a new package should be set with a non-empty list, and I asked the documentation for the justification.

> meta.maintainers must be set for new packages.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

It certainly looks like meta.maintainers would be a good empty list.

> Maintainers must be set. This can be the package submitter or a community member that accepts taking up maintainership of the package.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#new-packages

This clearly states that an existing maintainer is required.

> Step3
> Some notes:
> Add yourself as the maintainer of the package.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package

It tells us that the submitter should be a maintainer.

Based on these considerations, my conclusion is this.
New packages must have at least one person assigned as meta.maintainers.
That is usually the submitter, but others can be assigned with permission.
