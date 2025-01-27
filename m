From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.amazonka: fix build
Date: Mon, 27 Jan 2025 14:19:40 +0000
Message-ID: <376564.rc1930606071@nixpkgs.nixlore.dev>
In-Reply-To: <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
References: <376564@nixpkgs.nixlore.dev> <376564.patch.a761d45ca2e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376564#discussion_r1930606071
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3114,3 +3114,33 @@ in
> [...]
> +in
> +{
> +  amazonka-core = assert super.amazonka-core.version == "2.0"; lib.pipe
> +    super.amazonka-core
> +    [
> +      (setAmazonkaSourceRoot "lib/amazonka-core")
> +      (addBuildDepends [ self.microlens self.microlens-contra self.microlens-pro ])
> +      (overrideCabal (drv: { editedCabalFile = null; revision = null; }))

Instead of doing this, use `overrideSrc` for the source overrides which takes care of this automatically.
