From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.devgoldyutils, python312Packages.devgoldyutils: init at 3.0.0
Date: Mon, 20 May 2024 08:36:53 +0000
Message-ID: <312461.rc1606446332@nixpkgs.nixlore.dev>
In-Reply-To: <312461.rc1605161318@nixpkgs.nixlore.dev>
References: <312461@nixpkgs.nixlore.dev> <312461.rc1605161318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312461#discussion_r1606446332
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devgoldyutils/default.nix b/pkgs/development/python-modules/devgoldyutils/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "devgoldyutils" ];
> +
> +  meta = with lib; {
> +    description = "A collection of utility functions for Python used by mov-cli";
> +    homepage = "https://github.com/THEGOLDENPRO/devgoldyutils";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ roshaen ];
> +  };

The issue linked above is an on-going effort to clean it up

You aren't missing anything - both approaches will work, it's just that reducing the occurrences of `with lib` at a block level is the preferred approach, so we're trying to avoid introducing new packages which would have to be cleaned up later
