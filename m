From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tectonic, biber-for-tectonic: wrap tectonic with biber-2.17, fix #88067
Date: Wed, 13 Dec 2023 14:08:26 +0000
Message-ID: <273740.rc1425407631@nixpkgs.nixlore.dev>
In-Reply-To: <273740.rc1425315729@nixpkgs.nixlore.dev>
References: <273740@nixpkgs.nixlore.dev> <273740.rc1425315729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273740#discussion_r1425407631
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tectonic/wrapper.nix b/pkgs/tools/typesetting/tectonic/wrapper.nix
> @@ -0,0 +1,61 @@
> [...]
> +      This serves as a fix for:
> +      - https://github.com/tectonic-typesetting/tectonic/issues/893
> +    '';
> +    maintainers = with lib.maintainers; [ bryango ];
> +  };
> +
> +  ## produce the correct `meta.position` for `symlinkJoin`
> +  pos = builtins.unsafeGetAttrPos "description" meta;

Wait a minute... I think now even without specifying `pos` the auto-generated `meta.position` is correct for `symlinkJoin` (was not like this a while ago). It seems that someone fixed this for trivial builders! I will remove this line then!
