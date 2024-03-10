From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuya-device-sharing-sdk: init at 0.2.0, home-assistant: update component-packages
Date: Sun, 10 Mar 2024 12:14:48 +0000
Message-ID: <294706.rc1518835101@nixpkgs.nixlore.dev>
In-Reply-To: <294706.patch.a7016c1016f6@nixpkgs.nixlore.dev>
References: <294706@nixpkgs.nixlore.dev> <294706.patch.a7016c1016f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294706#discussion_r1518835101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +, cryptography
> +}:
> +let
> +  pname = "tuya-device-sharing-sdk";
> +  version = "0.2.0";
> +in
> +buildPythonPackage {
> +  inherit pname version;

```suggestion
  inherit pname version;
  pyproject = true;
```

Enables the more modern PEP517 build process. Requires configuring

```nix
build-system = [
	setuptools
]
```

Please right before `dependencies`.
