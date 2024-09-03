From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.kaleido: init at 0.2.1
Date: Tue, 03 Sep 2024 04:42:56 +0000
Message-ID: <339136.rc1741417495@nixpkgs.nixlore.dev>
In-Reply-To: <339136.rc1741389467@nixpkgs.nixlore.dev>
References: <339136@nixpkgs.nixlore.dev> <339136.rc1741389467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339136#discussion_r1741417495
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kaleido/default.nix b/pkgs/development/python-modules/kaleido/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +        url = "https://files.pythonhosted.org/packages/py2.py3/k/kaleido/kaleido-0.2.1-py2.py3-none-macosx_11_0_arm64.whl";
> +        hash = lib.fakeHash;
> +      };
> +    }
> +    ."${system}" or (throw "Unsupported system for ${pname}: ${system}");
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [

`nix-build -A python3Packages.kaleido.tests`
see https://nixos.org/manual/nixpkgs/stable/#var-meta-tests
