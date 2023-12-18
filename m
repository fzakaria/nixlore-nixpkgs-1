From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Mon, 18 Dec 2023 16:43:01 +0000
Message-ID: <275195.rc1430395883@nixpkgs.nixlore.dev>
In-Reply-To: <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev> <275195.patch.1642ca6fc6f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#discussion_r1430395883
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "tensordict"
> +    "tensordict._tensordict"
> +  ];
> +
> +  preCheck = ''
> +    # We have to delete the source because otherwise it is used intead the installed package.

let's keep comments out of nix strings. they unnecessarily affect drv hashes
