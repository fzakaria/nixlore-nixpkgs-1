From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:45:07 +0000
Message-ID: <346043.rc1786082670@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.8f8e240965a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786082670
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix b/pkgs/os-specific/darwin/apple-source-releases/mkAppleDerivation.nix
> @@ -0,0 +1,90 @@
> [...]
> +    lib.flip lib.extends attrs' (
> +      self: super:
> +      assert super ? releaseName;
> +      let
> +        inherit (super) releaseName;
> +        info = (lib.importJSON ./versions.json).${releaseName};
> +        files = lib.filesystem.listFilesRecursive (lib.path.append ./. releaseName);
> +        mesonFiles = lib.filter (hasBasenamePrefix "meson") files;

I guess the filesets API would be strictly worse for perf here?
