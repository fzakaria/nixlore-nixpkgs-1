From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Thu, 22 Aug 2024 12:03:16 +0000
Message-ID: <335221.rc1726926135@nixpkgs.nixlore.dev>
In-Reply-To: <335221.rc1720751350@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.rc1720751350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1726926135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    jsonschema
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  # Currently it's not possible to run the tests
> +  # ModuleNotFoundError: No module named 'genson.schema'
> +  doCheck = false;

Fails to build now. Please debug further. Maybe a directory in PWD is shadowing the import? We could just rm it in preCheck.
