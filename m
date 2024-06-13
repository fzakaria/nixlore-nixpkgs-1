From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.netbox-documents: init at 0.7.0; python311Packages.drf-extra-fields: init at 3.7.0
Date: Thu, 13 Jun 2024 11:06:44 +0000
Message-ID: <312866.rc1638023443@nixpkgs.nixlore.dev>
In-Reply-To: <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
References: <312866@nixpkgs.nixlore.dev> <312866.patch.7f233a76275c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312866#discussion_r1638023443
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netbox-documents/default.nix b/pkgs/development/python-modules/netbox-documents/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  dependencies = [
> +    drf-extra-fields
> +  ];
> +
> +  # there are no tests
> +  doCheck = false;
> +
> +  # also, we can't enable pythonImportsCheck probably because of the plugin system

After #311657 gets merged, you should be able to do:

```nix
  dontUsePythonImportsCheck = python.pythonVersion != netbox.python.pythonVersion;
  pythonImportsCheck = [ "netbox_documents" ];
```
