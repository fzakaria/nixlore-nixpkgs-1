From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: fix build; openvdb_11: init at 11.0.0
Date: Thu, 07 Nov 2024 13:47:52 +0000
Message-ID: <354095.rc1832711756@nixpkgs.nixlore.dev>
In-Reply-To: <354095.rc1831790706@nixpkgs.nixlore.dev>
References: <354095@nixpkgs.nixlore.dev> <354095.rc1831790706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354095#discussion_r1832711756
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openvdb/11.nix b/pkgs/development/libraries/openvdb/11.nix
> @@ -0,0 +1,19 @@
> [...]
> +    repo = "openvdb";
> +    rev = "v${version}";
> +    sha256 = "sha256-wDDjX0nKZ4/DIbEX33PoxR43dJDj2NF3fm+Egug62GQ=";
> +  };
> +  meta = old.meta // {
> +    license = lib.licenses.mpl20;
> +  };
> +})

Doing an inline override using this snippet definitely helped for a temp fix locally, thanks for that inspiration.
I have not checked, but presumably there might more packages that break on the openvdb 11.0->12.0 update, no?
