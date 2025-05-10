From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:20:04 +0000
Message-ID: <405551.rc2083273284@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083273284
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -85,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dgtk_doc=true"
>    ];
>  
> -  doCheck = true;
> +  doCheck = withSystemd;

Related to the above comments, this should be based on `udev.withSystemd` rather than a package argument. And we need a `nativeCheckInputs` to add `systemdMinimal` to the inputs for the check phase so that `udevadm` can be found. This of course does not need anything like `lib.optionals` since check inputs are automatically discarded when `doCheck = false`.
