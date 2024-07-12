From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Fri, 12 Jul 2024 02:19:26 +0000
Message-ID: <326372.rc1675019395@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1674706461@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1674706461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1675019395
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,224 @@
> [...]
> +          fontDirectories = [ pkgs.liberation_ttf_v2 ] ++ cfg.extraFonts;
> +        };
> +      };
> +      serviceConfig =
> +        {
> +          Type = "simple";
> +          DynamicUser = true;
> +          ExecStart = "${lib.getExe cfg.package} ${lib.escapeShellArgs args}";

Ty for the hardening options, forgot to add them.
