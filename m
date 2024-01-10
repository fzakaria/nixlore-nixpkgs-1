From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] netexec: fix packaging
Date: Wed, 10 Jan 2024 03:10:04 +0000
Message-ID: <279879.rc1446834483@nixpkgs.nixlore.dev>
In-Reply-To: <279879.r1812335056@nixpkgs.nixlore.dev>
References: <279879@nixpkgs.nixlore.dev> <279879.r1812335056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279879#discussion_r1446834483
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-easyconfig/default.nix b/pkgs/development/python-modules/python-easyconfig/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    hash = "sha256-B5Wubw/t6kltwLQdeOrO6QYg4MzIk1MjFXGVMSMp+mA=";
> +  };
> +
> +  # Fix tests, otherwise we get the following error:
> +  # Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace '[pytest]' '[tool:pytest]'
> +  '';

Send this upstream.
