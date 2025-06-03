From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:34:34 +0000
Message-ID: <406740.rc2124968884@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124968884
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/schema.nix b/pkgs/development/cuda-modules/_cuda/db/schema.nix
> @@ -0,0 +1,608 @@
> [...]
> +      ) (lib.head defs) (lib.tail defs)).value;
> +  StrByLength = mkOptionType {
> +    name = "StrByLength";
> +    description = "string (merged by choosing longest)";
> +    descriptionClass = "noun";
> +    check = lib.isString;
> +    merge = mergeByLength lib.stringLength;
> +  };

Is there a way to avoid the need for this type? I worry that equating priority to length is a bad design choice.
