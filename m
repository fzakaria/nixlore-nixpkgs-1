From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpt4all-bindings: init at version 3.2.1
Date: Fri, 13 Sep 2024 08:47:22 +0000
Message-ID: <340717.rc1758456223@nixpkgs.nixlore.dev>
In-Reply-To: <340717.rc1758216596@nixpkgs.nixlore.dev>
References: <340717@nixpkgs.nixlore.dev> <340717.rc1758216596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340717#discussion_r1758456223
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all-bindings/default.nix b/pkgs/development/python-modules/gpt4all-bindings/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/${python.sitePackages}/
> +    cp -r gpt4all $out/${python.sitePackages}/gpt4all
> +  '';
> +
> +  pythonImportsCheck = [ "gpt4all" ];
> +

So I enabled tests, and after removing those needing network connection to download a large LLM and do inference, it left me with 0 tests left to execute.
So I just let them disabled, and added a comment on why
