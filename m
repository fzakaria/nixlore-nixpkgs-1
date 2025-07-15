From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xfox: init at 1.0.0
Date: Tue, 15 Jul 2025 20:13:17 +0000
Message-ID: <425528.rc2208563852@nixpkgs.nixlore.dev>
In-Reply-To: <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
References: <425528@nixpkgs.nixlore.dev> <425528.patch.46a04bef6bce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425528#discussion_r2208563852
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfox/package.nix b/pkgs/by-name/xf/xfox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +  propagatedBuildInputs = [
> +    python3Packages.evdev
> +    python3Packages.libevdev
> +    python3Packages.setuptools
> +  ];
> +  postPatch = ''
> +    substituteInPlace setup.py --replace "evdev-binary" "evdev"

```suggestion
    substituteInPlace setup.py --replace-fail "evdev-binary" "evdev"
```
Plain `--replace` is deprecated and warns when used iirc. `--replace-fail` is safer since you'll know something changed here, and won't just quietly fail
