From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xonsh.xontribs.xontrib-*: init at various
Date: Wed, 11 Dec 2024 17:11:22 +0000
Message-ID: <354733.rc1880590329@nixpkgs.nixlore.dev>
In-Reply-To: <354733.rc1879398001@nixpkgs.nixlore.dev>
References: <354733@nixpkgs.nixlore.dev> <354733.rc1879398001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354733#discussion_r1880590329
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/xonsh.nix b/nixos/modules/programs/xonsh.nix
> @@ -32,6 +32,38 @@ in
> [...]
> +          Take care in using this option along with manually defining the package
> +          option above, as the two can result in conflicting sets of build dependencies.
> +          This option assumes that the package option has an overridable argument
> +          called `extraPackages`, so if you override the package option but also
> +          intend to use this option, be sure that your resulting package still honors
> +          the necessary option.
> +        '';
> +      };

This was addressed in the review of my original PR. Xontribs are intentionally hobbled code and do not need to exclusively be written in Python (they can also be written in Xonsh syntax itself). Rather than using the established methods for Python plugin detection, Xonsh requires that its plugins all drop their entry point into the same folder and leave out the `__init__.py` file. Xonsh itself provides that init file and then looks for the xontribs in that directory. As such, xontribs are not truly valid Python packages and really shouldn't be handled as such.
