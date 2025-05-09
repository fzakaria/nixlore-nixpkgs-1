From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.37
Date: Fri, 09 May 2025 12:50:47 +0000
Message-ID: <356035.rc2081604628@nixpkgs.nixlore.dev>
In-Reply-To: <356035.patch.51915e62c3c6@nixpkgs.nixlore.dev>
References: <356035@nixpkgs.nixlore.dev> <356035.patch.51915e62c3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356035#discussion_r2081604628
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amulet-core/default.nix b/pkgs/development/python-modules/amulet-core/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  pythonImportsCheck = [ "amulet" ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  preCheck = ''
> +    # Required for tests that want to write to the home directory
> +    export HOME=$(mktemp -d)

Making use of `writableTmpDirAsHomeHook` instead of would be nicer.
