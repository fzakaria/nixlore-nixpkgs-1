From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.ydata-profiling: init at 4.7.0
Date: Tue, 16 Apr 2024 04:23:46 +0000
Message-ID: <303350.rc1566688207@nixpkgs.nixlore.dev>
In-Reply-To: <303350.patch.4e8e04a6ed19@nixpkgs.nixlore.dev>
References: <303350@nixpkgs.nixlore.dev> <303350.patch.4e8e04a6ed19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303350#discussion_r1566688207
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/visions/default.nix b/pkgs/development/python-modules/visions/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      "5fe9dd0c2a5ada0162a005c880bac5296686a5aa"; # no tagged release for 0.7.6
> +    hash = "sha256-SZzDXm+faAvrfSOT0fwwAf9IH7upNybwKxbjw1CrHj8=";
> +  };
> +
> +  propagatedBuildInputs = [ attrs multimethod networkx numpy pandas ];
> +
> +  nativeCheckInputs = [ pytestCheckHook imagehash ]
> +    ++ passthru.optional-dependencies.type-geometry

If you would like these passthrus to be overridable, do something like

```
buildPythonPackage (final: rec {
  # snip
  ++ final.passthru.optional-dependencies.type-geometry
  ++ final.passthru...
```
