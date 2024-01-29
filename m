From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keyring-pass: init at 0.9.2
Date: Mon, 29 Jan 2024 08:28:16 +0000
Message-ID: <269409.rc1469229527@nixpkgs.nixlore.dev>
In-Reply-To: <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
References: <269409@nixpkgs.nixlore.dev> <269409.patch.6734bc99f7c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269409#discussion_r1469229527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring-pass/default.nix b/pkgs/development/python-modules/keyring-pass/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = "keyring_pass";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-Sf7eDOB3prH2s6BzdBtxewSweC0ibLXVxNHBJRRaJe4=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace keyring_pass/__init__.py \
> +      --replace 'pass_binary = "pass"' 'pass_binary = "${pass}/bin/pass"'

```suggestion
      --replace-fail 'pass_binary = "pass"' 'pass_binary = "${lib.getExe pass}"'
```
