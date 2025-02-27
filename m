From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.planetary-computer: init at 1.0.0
Date: Thu, 27 Feb 2025 16:03:13 +0000
Message-ID: <383347.rc1973893088@nixpkgs.nixlore.dev>
In-Reply-To: <383347.rc1973389198@nixpkgs.nixlore.dev>
References: <383347@nixpkgs.nixlore.dev> <383347.rc1973389198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383347#discussion_r1973893088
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

The above code worked but finally it seems that the cli doesn't have any argument for version. Possibly we can remove this check ? 

```
       > Did not find version 1.0.0 in the output of the command /nix/store/q6zbin6kalfwq3rq6akm8956zwjyciys-python3.12-planetary-computer-1.0.0/bin/planetarycomputer --version
       > Usage: planetarycomputer [OPTIONS] COMMAND [ARGS]...
       > Try 'planetarycomputer --help' for help.
       >
       > Error: No such option: --version
```
