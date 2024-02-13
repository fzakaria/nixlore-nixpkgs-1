From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Tue, 13 Feb 2024 09:36:53 +0000
Message-ID: <267461.rc1487484370@nixpkgs.nixlore.dev>
In-Reply-To: <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.patch.1b3b571e5327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1487484370
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marcel/package.nix b/pkgs/by-name/ma/marcel/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    bash
> +  ] ++ (with python3Packages; [
> +    dill
> +    psutil
> +    setuptools

setuptools should be in `nativeBuildInputs` not `propagatedBuildInputs` as it is just used to build the package but not required afterwards. that should be fixed, the rest of the comment is just nits.


bash can just be in `buildInputs` and can use pythonPath for the rest rather than propagatedBuildInputs. propagatedBuildInputs would be needed if you were importing marcel in some other python package, but since this is an application, you're not, so `pythonPath` is sufficient.

this whole thing could be written as:
```nix
  nativeBuildInputs = with python3Packages; [
    setuptools
  ];

  buildInputs = [
    bash
  ];

  pythonPath = with python3Packages; [
    dill
    psutil
  ];
```
