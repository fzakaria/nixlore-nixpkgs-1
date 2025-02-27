From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 15:09:44 +0000
Message-ID: <383347.rc1973789889@nixpkgs.nixlore.dev>
In-Reply-To: <383347.rc1973389198@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev> <383347.rc1973389198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#discussion_r1973789889
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/planetary-computer/default.nix b/pkgs/development/python-modules/planetary-computer/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +      azure-storage-blob
> +    ];
> +  };
> +
> +  pythonImportsCheck = [
> +    "planetary_computer"
> +  ];
> +

Thanks @GaetanLepage !

The `versionCheckProgramArg = [ "--version" ]` seems to have some issue because the main program is `planetarycomputer`  [c.f](https://github.com/microsoft/planetary-computer-sdk-for-python#installation) however the Nix is searching for `planetary-computer` in the bin folder. 

Any suggestion on how we can fix it ?
