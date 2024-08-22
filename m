From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Thu, 22 Aug 2024 14:01:21 +0000
Message-ID: <336227.rc1727121786@nixpkgs.nixlore.dev>
In-Reply-To: <336227.r2254601102@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.r2254601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1727121786
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ol+5kbq9LqhRlm4NvcX02PZJqz5lDjASmDsp/V0Y8i0=";
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    colorama

`colorama` should go to `dependencies`.
https://github.com/VUnit/vunit/blob/80bba0551d8b9df2c47ca087096ae6a7ae30e9d5/setup.py#L81
