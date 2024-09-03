From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] slither-analyzer: 0.10.3 -> 0.10.4 | python312Packages.web3: 6.5.0 -> 6.20.3 | python312Packages.pyunormalize: init at 15.1.0 | python312Packages.prettytable: 3.10.1 -> 3.10.2
Date: Tue, 03 Sep 2024 19:05:44 +0000
Message-ID: <337542.rc1742541276@nixpkgs.nixlore.dev>
In-Reply-To: <337542.rc1742004188@nixpkgs.nixlore.dev>
References: <337542@nixpkgs.nixlore.dev> <337542.rc1742004188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337542#discussion_r1742541276
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyunormalize/default.nix b/pkgs/development/python-modules/pyunormalize/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "15.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-z0qHRRoPHLdpEaqX9DL0V54fVkovDITOSIxzpzkBtsE=";
> +  };
> +
> +  doCheck = true;

Yes, it seems so. I wasn't sure about it myself, and I thought it would be better for the maintainers to not rely on implicit knowledge. I could also remove it, it doesn't seem to be a very unified thing in the code base:

```
$ git grep 'doCheck = true' pkgs/development/python-modules| wc -l
94
```
