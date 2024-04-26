From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonschema: init at 5.3.1
Date: Fri, 26 Apr 2024 01:24:52 +0000
Message-ID: <306835.rc1580331801@nixpkgs.nixlore.dev>
In-Reply-To: <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
References: <306835@nixpkgs.nixlore.dev> <306835.patch.2d1ac1a64b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306835#discussion_r1580331801
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsonschema/package.nix b/pkgs/by-name/js/jsonschema/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  version = "5.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "santhosh-tekuri";
> +    repo = "jsonschema";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-ANo9OkdNVCjV5uEqr9lNNbStquNb/3oxuTfMqE2nUzo=";
> +  } + "/cmd/jv";

Just to enable auto update PRs:
```nix
  src = fetchFromGitHub {
    owner = "santhosh-tekuri";
    repo = "jsonschema";
    rev = "refs/tags/v${version}";
    hash = "sha256-ANo9OkdNVCjV5uEqr9lNNbStquNb/3oxuTfMqE2nUzo=";
  };
  sourceRoot = "source/cmd/jv";
  passthru.updateScript = nix-update-script { };
```
