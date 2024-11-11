From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silx: init at 2.1.1, fabio: init at 24.4.0
Date: Mon, 11 Nov 2024 11:53:41 +0000
Message-ID: <340000.rc1836556089@nixpkgs.nixlore.dev>
In-Reply-To: <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev> <340000.patch.d887275508bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000#discussion_r1836556089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabio/default.nix b/pkgs/development/python-modules/fabio/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # While building, it tries to run version.py, which has a #!/usr/bin/env python3 shebang
> +  postPatch = ''
> +    patchShebangs --build version.py
> +  '';
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
