From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netbox-reorder-rack: init at 1.0.0
Date: Wed, 05 Jun 2024 15:01:15 +0000
Message-ID: <311657.rc1627955696@nixpkgs.nixlore.dev>
In-Reply-To: <311657.patch.ce84d1e7a74c@nixpkgs.nixlore.dev>
References: <311657@nixpkgs.nixlore.dev> <311657.patch.ce84d1e7a74c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311657#discussion_r1627955696
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-reorder-rack/default.nix b/pkgs/development/python-modules/netbox-reorder-rack/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  checkInputs = [ netbox ];
> +
> +  preFixup = ''
> +    export PYTHONPATH=${netbox}/opt/netbox/netbox:$PYTHONPATH
> +  '';
> +
> +  dontUsePythonImportsCheck = python.pythonVersion != netbox.pythonVersion;

```suggestion
  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
```

Why not build netbox with the correct python version?
