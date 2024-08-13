From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Tue, 13 Aug 2024 09:00:25 +0000
Message-ID: <264454.rc1714932734@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1714932734
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "safing";
> +    repo = "portmaster";
> +    rev = "v${version}";
> +    hash = "sha256-K/HEDVWgjW//m+CqIiL+xgKRObNMOtjY1Z8myTkDXSw=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace service/updates/main.go --replace 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'

```suggestion
    substituteInPlace service/updates/main.go --replace-fail 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'
```
