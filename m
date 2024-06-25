From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] antimatter-dimensions: init at 0-unstable-2024-05-11
Date: Tue, 25 Jun 2024 02:45:50 +0000
Message-ID: <317242.rc1651910111@nixpkgs.nixlore.dev>
In-Reply-To: <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
References: <317242@nixpkgs.nixlore.dev> <317242.patch.3cf2c9a01847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317242#discussion_r1651910111
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antimatter-dimensions/package.nix b/pkgs/by-name/an/antimatter-dimensions/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeBuildInputs = [
> +    # build script calls git to get git hash, message and author
> +    # since fetchFromGitHub doesn't provide this information
> +    # create a dummy git
> +    (writeScriptBin "git" ''
> +      echo "unknown"
> +    '')
> +  ];

```suggestion
  src = fetchFromGitHub {
    owner = "IvarK";
    repo = "AntimatterDimensionsSourceCode";
    rev = "b3a254af60207a03d04473bb81726e921f5b2c61";
    hash = "sha256-+G9mNilt5Ewja5P+Bt312EcCJknMu7FOMn5b4FseAyQ=";
    leaveDotGit = true;
  };
  nativeBuildInputs = [
    git
  ];
```

Obviously git has to also be added to the inputs.
