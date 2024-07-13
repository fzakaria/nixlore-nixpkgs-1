From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] otb: init at 9.0.0
Date: Sat, 13 Jul 2024 18:37:40 +0000
Message-ID: <325630.rc1676877861@nixpkgs.nixlore.dev>
In-Reply-To: <325630.rc1676870898@nixpkgs.nixlore.dev>
References: <325630@nixpkgs.nixlore.dev> <325630.rc1676870898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325630#discussion_r1676877861
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
> @@ -0,0 +1,162 @@
> [...]
> +    ++ optionals enablePython [
> +      python3
> +    ]
> +    ++ optionals enablePython pythonInputs;
> +
> +  doInstallCheck = false;
> +
> +  pythonPath = optionals enablePython pythonInputs;

@SuperSandro2000  Also a separate question, OTB generates python related file inside the path `$out/lib/otb/python/`, if complied with python. The folder contains 2 files `_otbApplication.so` and `otbApplication.py`. Currently any user who uses this package can try to set `PYTHONPATH` pointing to the path directly, which should allow one to import `otb` via python

Example for a flake.nix:
```
otbPath = with pkgs; pkgs.lib.makeLibraryPath [otb];
postShellHook = ''
          export PYTHONPATH="$PYTHONPATH:${otbPath}/otb/python"
        '';
```

But I wonder if there is a better way that can be done such that it can be imported via python without an user having to set PYTHONPATH. Do you have any suggestion on how this can be done ?
