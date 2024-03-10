From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tuya-device-sharing-sdk: init at 0.2.0, home-assistant: update component-packages
Date: Sun, 10 Mar 2024 12:13:28 +0000
Message-ID: <294706.rc1518834878@nixpkgs.nixlore.dev>
In-Reply-To: <294706.patch.a7016c1016f6@nixpkgs.nixlore.dev>
References: <294706@nixpkgs.nixlore.dev> <294706.patch.a7016c1016f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294706#discussion_r1518834878
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix b/pkgs/development/python-modules/tuya-device-sharing-sdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-fu8zh59wlnxtstNbNL8mIm10tiXy22oPbi6oUy5x8c8=";
> +  };
> +
> +  postPatch = ''
> +    touch requirements.txt
> +  '';
> +
> +  doCheck = false;

```suggestion
  doCheck = false; # no tests
```

If the package does not have tests, we require configuring `pythonImportsCheck` with sensible modules that we can import to test the package doesn't break.
