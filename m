From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlterm: Make it more intuitive to disable mlimgloader
Date: Wed, 05 Jun 2024 07:35:50 +0000
Message-ID: <316949.rc1627160145@nixpkgs.nixlore.dev>
In-Reply-To: <316949.patch.2b79de3881aa@nixpkgs.nixlore.dev>
References: <316949@nixpkgs.nixlore.dev> <316949.patch.2b79de3881aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316949#discussion_r1627160145
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -73,6 +74,8 @@
>    bidi = true;
>    # Open Type layout support, (substituting glyphs with opentype fonts)
>    otl = true;
> +  # See comment above for enableTools.mlimgloader
> +  image = enableTools.mlimgloader;

So if I'm understanding this correctly, mlimgloader implies image and the other way around too?

In that case we should probably add an `==` assertion.
