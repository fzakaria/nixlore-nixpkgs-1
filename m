From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailmanPackages.python3: fix markdown support
Date: Tue, 25 Jun 2024 12:43:38 +0000
Message-ID: <321136.rc1652750882@nixpkgs.nixlore.dev>
In-Reply-To: <321136.rc1649598455@nixpkgs.nixlore.dev>
References: <321136@nixpkgs.nixlore.dev> <321136.rc1649598455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321136#discussion_r1652750882
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
> @@ -28,6 +28,10 @@ python3.override {
>            hash = "sha256-WF3FFrnrBCphnvCjnD19Vf6BvbTfCaUsnN3g0Hvxqn0=";
>          };
>        });
> +
> +      readme-renderer = super.readme-renderer.overridePythonAttrs (_: {
> +        propagatedBuildInputs = [ self.cmarkgfm ];
> +      });

buildPythonPackage has a mechanism to express optional-dependencies, so I think we'd just use that.

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
