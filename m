From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Tue, 01 Dec 2026 18:14:15 +0000
Message-ID: <405028.rc4758757354@nixpkgs.nixlore.dev>
In-Reply-To: <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.patch.8e15605fd2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r4758757354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yoctopuce/default.nix b/pkgs/development/python-modules/yoctopuce/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  build-system = [ hatchling ];
> +
> +  postInstall = ''
> +    rm -r $out/${python.sitePackages}/yoctopuce/cdll
> +  '';
> +
> +  pythonImportsCheck = [ "yoctopuce.yocto_api" ];

here we also have no tests, right?
