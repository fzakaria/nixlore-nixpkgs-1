From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eg25-manager: init at 0.4.6
Date: Fri, 26 Jul 2024 20:29:20 +0000
Message-ID: <330260.rc1693579107@nixpkgs.nixlore.dev>
In-Reply-To: <330260.patch.38653c5be271@nixpkgs.nixlore.dev>
References: <330260@nixpkgs.nixlore.dev> <330260.patch.38653c5be271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330260#discussion_r1693579107
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eg/eg25-manager/package.nix b/pkgs/by-name/eg/eg25-manager/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = "eg25-manager";
> +    rev = finalAttrs.version;
> +    hash = "sha256-2JsdwK1ZOr7ljNHyuUMzVCpl+HV0C5sA5LAOkmELqag=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace 'udev/80-modem-eg25.rules' \
> +      --replace-fail '/bin/grep' '${gnugrep}/bin/grep'

```suggestion
      --replace-fail '/bin/grep' '${lib.getExe gnugrep}'
```
