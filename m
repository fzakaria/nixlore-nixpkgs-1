From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Avoid top-level `with ...;` in the Python packages in `pkgs/tools/`
Date: Thu, 28 Mar 2024 01:56:46 +0000
Message-ID: <299278.rc1542220736@nixpkgs.nixlore.dev>
In-Reply-To: <299278.patch.d8a81cd1f86e@nixpkgs.nixlore.dev>
References: <299278@nixpkgs.nixlore.dev> <299278.patch.d8a81cd1f86e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299278#discussion_r1542220736
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -56,8 +56,37 @@ let
>      });
>    };
>  
> +
> +  inherit (lib) licenses maintainers optionalString;
> +
> +  inherit (py.pkgs)

As in the other PR, I find this duplication unreasonable. It spreads the origin declaration and use too far apart, will be a pain to update given the number of entries, and isn't necessary at all, because these symbols are used in straightfoward ways. I'd just do `with py.pkgs; [ ... ]` in those places and call it a day.
