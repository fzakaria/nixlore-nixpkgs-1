From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream: init at 2.4.1
Date: Fri, 28 Mar 2025 18:22:24 +0000
Message-ID: <383451.rc2019138398@nixpkgs.nixlore.dev>
In-Reply-To: <383451.rc2019086048@nixpkgs.nixlore.dev>
References: <383451@nixpkgs.nixlore.dev> <383451.rc2019086048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383451#discussion_r2019138398
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildstream/package.nix b/pkgs/by-name/bu/buildstream/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    requests
> +    ruamel-yaml
> +    ruamel-yaml-clib
> +    tomlkit
> +    ujson
> +  ];
> +
> +  propagatedBuildInputs = [

I think this should work if `bubblewrap` is in `nativeBuildInputs`. Buildstream uses sandboxes with bubblewrap, and this is done over an abstractive layer.
