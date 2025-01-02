From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] alphafold3: init at 3.0.0-unstable-2024-12-20
Date: Thu, 02 Jan 2025 14:59:33 +0000
Message-ID: <370254.rc1900962754@nixpkgs.nixlore.dev>
In-Reply-To: <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev> <370254.patch.18b2cec48b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254#discussion_r1900962754
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alphafold3/package.nix b/pkgs/by-name/al/alphafold3/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +
> +  postFixup = ''
> +    $out/bin/build_data
> +  '';
> +
> +  pythonImportsCheck = [ "alphafold3" ];
> +
> +  # there are some tests, but they are difficult to run

you can run them using `pytestCheckHook` in nativeCheckInputs then unselecting tests using `disabledTests`
