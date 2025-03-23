From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-stac: init at 0.10.1
Date: Sun, 23 Mar 2025 02:38:13 +0000
Message-ID: <392056.rc2008995563@nixpkgs.nixlore.dev>
In-Reply-To: <392056.rc2008989168@nixpkgs.nixlore.dev>
References: <392056@nixpkgs.nixlore.dev> <392056.rc2008989168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392056#discussion_r2008995563
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rio-stac/default.nix b/pkgs/development/python-modules/rio-stac/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [
> +    jsonschema
> +    pytestCheckHook
> +  ];
> +
> +  versionCheckProgramArg = [ "--version" ];

Thanks @ethancedwards8 !

I think I missed to add a `mainProgram`. Technically this can also be used as a cli. [c.f](https://github.com/developmentseed/rio-stac/blob/db233e697d1bbb80ae44edb6ceb4d23d883e7909/pyproject.toml#L50), [c.f](https://developmentseed.org/rio-stac/intro/) 

However it seems like when I build it, it doesn't generate any file inside bin folder.  Ideally [this](https://github.com/developmentseed/rio-stac/blob/main/rio_stac/scripts/cli.py) should be there.

Anyways I will remove it.
