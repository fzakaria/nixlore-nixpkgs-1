From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linien: init at 1.0.0
Date: Thu, 30 Nov 2023 06:53:58 +0000
Message-ID: <269358.rc1410227822@nixpkgs.nixlore.dev>
In-Reply-To: <269358.rc1403200533@nixpkgs.nixlore.dev>
References: <269358@nixpkgs.nixlore.dev> <269358.rc1403200533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269358#discussion_r1410227822
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    importlib-metadata
> +    numpy
> +    rpyc
> +    scipy
> +  ];
> +

Sorry for the late reply.

We need to add pytestCheckHook, linien-common and linien-client to nativeCheckInputs.
Also, looking at some test files, it looks like numpy and scipy are needed as well.

Regarding the test packages, ipykernel's tests.nix would be helpful, and you can use buildPythonPackages with `pyproject = false`.
The src could be shared with linien-common.
