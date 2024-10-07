From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Mon, 07 Oct 2024 11:14:37 +0000
Message-ID: <312866.rc1790019085@nixpkgs.nixlore.dev>
In-Reply-To: <312866.patch.75cedf7fb09d@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.patch.75cedf7fb09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1790019085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/drf-extra-fields/default.nix b/pkgs/development/python-modules/drf-extra-fields/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    django
> +    djangorestframework
> +    filetype
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-django

The tests seem to require psycopg2 (see ofborg logs) but that's undocumented. Maybe in the meantime we got a django update? don't really know. https://github.com/Hipo/drf-extra-fields/blob/8c18a7542c8a38fe3dccd1874a74a38410aa3a7f/drf_extra_fields/compat.py#L6
