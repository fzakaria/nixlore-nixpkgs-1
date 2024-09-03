From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Tue, 03 Sep 2024 03:49:06 +0000
Message-ID: <339136.rc1741392020@nixpkgs.nixlore.dev>
In-Reply-To: <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.patch.7edc3b600d3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1741392020
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        hash = lib.fakeHash;
> +      };
> +      aarch64-darwin = fetchurl {
> +        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-0.2.1-py2.py3-none-macosx_11_0_arm64.whl";
> +        hash = lib.fakeHash;
> +      };
> +    }
> +    ."${system}" or (throw "Unsupported system for ${pname}: ${system}");

```suggestion
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system for ${pname}: ${stdenv.hostPlatform.system}");
```
