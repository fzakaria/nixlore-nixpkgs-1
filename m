From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hcipy: init at 0.6.0
Date: Sun, 03 Nov 2024 18:04:03 +0000
Message-ID: <341906.rc1827034941@nixpkgs.nixlore.dev>
In-Reply-To: <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
References: <341906@nixpkgs.nixlore.dev> <341906.patch.aa5a815549e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341906#discussion_r1827034941
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hcipy/default.nix b/pkgs/development/python-modules/hcipy/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  pyproject = true;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-Kt2T6EgCrPTJGiygjmFUh1HH1DthFcZ2mMlnlu0HxsE=";
> +  };
> +
> +  build-system = [ setuptools-scm ] ++ lib.optionals (pythonOlder "3.9") [ importlib-resources ];

```suggestion
  build-system = [ setuptools-scm ];
```
Oldest Python in nixpkgs is 3.9, and it doesn't even build on that version due to dependencies.
