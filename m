From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [python312Packages.]colcon: init at 0.19.0
Date: Mon, 07 Apr 2025 21:51:39 +0000
Message-ID: <396754.c2784711938@nixpkgs.nixlore.dev>
In-Reply-To: <396754@nixpkgs.nixlore.dev>
References: <396754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396754#issuecomment-2784711938
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is looking much better indeed! Thank you @Guelakais
> > Also, as this is an executable tool, create a file at `pkgs/by-name/co/colcon/package.nix` containing the single line:
> > ```nix
> > { python3Packages }: with python3Packages; toPythonApplication colcon
> > ```
> 
> Because I've espacially build colcon against python312, it's :
> 
> ```nix
> { python312Packages }: with python312Packages; toPythonApplication colcon
> ```

No, this should be `python3Packages` so that it uses whatever the default (or overridden) `python` version is.
We use `python312Packages` in the PR title to tell ofborg to build a specific version (although, I think it would have picked 3.12 anyways).
