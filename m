From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.marqo: init at 3.11.0
Date: Tue, 22 Oct 2024 19:14:59 +0000
Message-ID: <335519.rc1811256888@nixpkgs.nixlore.dev>
In-Reply-To: <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
References: <335519@nixpkgs.nixlore.dev> <335519.patch.887a02ef6907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335519#discussion_r1811256888
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/marqo/default.nix b/pkgs/development/python-modules/marqo/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "marqo-ai";
> +    repo = "py-marqo";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-qwGSw6NJJzay1hvSKIkV7ONlrxut196j2pQRCWYI3YI=";
> +  };
> +

```suggestion

  pythonRelaxDeps = [
    "urllib3"
  ];
```
Package does not use urllib3 directly. Our other python packages work with urllib3 version 2, I think.
