From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.traittypes: unstable-2019-06-23 -> 0.2.1-unstable-2020-07-17
Date: Sat, 27 Jul 2024 16:49:28 +0000
Message-ID: <330236.rc1693986465@nixpkgs.nixlore.dev>
In-Reply-To: <330236.rc1693945938@nixpkgs.nixlore.dev>
References: <330236@nixpkgs.nixlore.dev> <330236.rc1693945938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330236#discussion_r1693986465
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/traittypes/default.nix b/pkgs/development/python-modules/traittypes/default.nix
> @@ -14,47 +13,40 @@
> [...]
> -      url = "https://github.com/minrk/traittypes/commit/a02441e5b259e5858453a853207260c9bd4efbb5.patch";
> -      sha256 = "120dsvr5nksizw75z1ah3h38mi399fxbvz5anakica557jahi0aw";
> -    })
> -  ];
> +  postPatch = ''
> +    substituteInPlace traittypes/tests/test_traittypes.py \
> +      --replace-fail "np.int" "int"
> +  '';

I felt this was the simplest solution, and I don't really have the energy to send patches to every single upstream that isn't maintained but needs patches. If someone else wants to, they're welcome to, and I'd be glad to adopt that patch here instead.
