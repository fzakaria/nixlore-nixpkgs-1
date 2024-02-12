From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Mon, 12 Feb 2024 11:42:37 +0000
Message-ID: <278454.rc1486068966@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1485677087@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1485677087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1486068966
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +    packageOverrides = self: super: {
> +      pydantic = self.pydantic_1;
> +    };
> +  };
> +
> +  crfpp = stdenv.mkDerivation {
> +    pname = "mealie-crfpp";
> +    version = "master";

If this is a package others might rely on, yes. If this is a "vendored" dependency, it's fine to keep it in here. Though as @SuperSandro2000 said, please use the standard version format used for things built from git revisions rather than tags.
