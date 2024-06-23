From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailmanPackages.python3: fix markdown support
Date: Sun, 23 Jun 2024 23:18:59 +0000
Message-ID: <321136.rc1650205342@nixpkgs.nixlore.dev>
In-Reply-To: <321136.rc1649598455@nixpkgs.nixlore.dev>
References: <321136@nixpkgs.nixlore.dev> <321136.rc1649598455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321136#discussion_r1650205342
X-GitHub-Login: fpletz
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

Sorry for merging this myself.

The dependency is an optional feature and not strictly required for `readme_renderer`: https://github.com/pypa/readme_renderer/blob/main/pyproject.toml#L34-L35. Since mailman does require this feature, I thought it would be fitting to add this to the overrides instead of adding the dependency to `readme_renderer` to follow upstream.

Any other suggestions?
