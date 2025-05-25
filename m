From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mcpo: init at 0.0.18
Date: Sun, 25 May 2025 16:15:30 +0000
Message-ID: <410836.rc2106244554@nixpkgs.nixlore.dev>
In-Reply-To: <410836.patch.967d41114955@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev> <410836.patch.967d41114955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836#discussion_r2106244554
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  build-system = [
> +    hatchling
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest

We have a hook to avoid invoking `pytest` manually in the checkPhase
```suggestion
    pytestCheckHook
```
You may also want to move `nativeCheckInputs` under dependencies
