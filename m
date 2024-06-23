From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Re-add grab-site with updates to dependencies for python 3.12
Date: Sun, 23 Jun 2024 21:36:26 +0000
Message-ID: <321601.rc1650190167@nixpkgs.nixlore.dev>
In-Reply-To: <321601.patch.711058531067@nixpkgs.nixlore.dev>
References: <321601@nixpkgs.nixlore.dev> <321601.patch.711058531067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321601#discussion_r1650190167
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ludios_wpull/default.nix b/pkgs/development/python-modules/ludios_wpull/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      });
> +    })
> +  ];
> +  py = python.override {
> +    # Put packageOverrides at the start so they are applied after defaultOverrides
> +    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
> +  };
> +in with py.pkgs; buildPythonPackage rec {

```suggestion
in with py.pkgs; buildPythonApplication rec {
```
