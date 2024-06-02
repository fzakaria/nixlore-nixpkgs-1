From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.40
Date: Sun, 02 Jun 2024 17:13:04 +0000
Message-ID: <311340.rc1623571107@nixpkgs.nixlore.dev>
In-Reply-To: <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
References: <311340@nixpkgs.nixlore.dev> <311340.patch.61d1d59c32e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311340#discussion_r1623571107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mackup/package.nix b/pkgs/by-name/ma/mackup/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  pythonImportsCheck = [ "mackup" ];
> +
> +  checkPhase = "nosetests --with-coverage --cover-branches --cover-package=mackup";
> +  postPatch = ''
> +    substituteInPlace mackup/utils.py \
> +      --replace-fail '"/usr/bin/pgrep"' '"${lib.getExe' procps "pgrep"}"'
> +  '';

```suggestion
  checkPhase = ''
    nosetests
  '';
```
we don't care about coverage or even want to abort the build it is below XX
