From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailmanPackages.python3: fix markdown support
Date: Sat, 22 Jun 2024 08:04:58 +0000
Message-ID: <321136.rc1649598455@nixpkgs.nixlore.dev>
In-Reply-To: <321136.patch.04952ac5c3b8@nixpkgs.nixlore.dev>
References: <321136@nixpkgs.nixlore.dev> <321136.patch.04952ac5c3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321136#discussion_r1649598455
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

What? Why do we only add this for mailman, and not the general readme-renderer package?

We were about to be able to eliminate the last remaining override…
