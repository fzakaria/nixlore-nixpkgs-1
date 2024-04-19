From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] private-gpt: init at 0.5.0
Date: Fri, 19 Apr 2024 18:15:10 +0000
Message-ID: <299738.rc1572745134@nixpkgs.nixlore.dev>
In-Reply-To: <299738.rc1572733154@nixpkgs.nixlore.dev>
References: <299738@nixpkgs.nixlore.dev> <299738.rc1572733154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299738#discussion_r1572745134
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/private-gpt/package.nix b/pkgs/by-name/pr/private-gpt/package.nix
> @@ -0,0 +1,13 @@
> [...]
> +
> +python3Packages.toPythonApplication (python3Packages.private-gpt.overrideAttrs (oldAttrs: {
> +  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ makeBinaryWrapper ];
> +
> +  postInstall = ''
> +    makeWrapper ${python3Packages.python.interpreter} $out/bin/private-gpt \
> +      --prefix PYTHONPATH : "$PYTHONPATH" \
> +      --add-flags "-m private_gpt"

I don't use python usually and I'm not acquainted with its ecosystem. So the least help is very welcome .
