From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Mon, 18 Dec 2023 16:43:26 +0000
Message-ID: <275195.rc1430396294@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.22f14055afdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1430396294
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "torchrl"
> +    "torchrl._torchrl"
> +  ];
> +
> +  preCheck = ''
> +    # We have to delete the source because otherwise it is used intead the installed package.

let's keep comments out of nix strings. they unnecessarily affect drv hashes
