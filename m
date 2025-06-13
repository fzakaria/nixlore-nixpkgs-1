From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quickshell: init at 0.1.0
Date: Fri, 13 Jun 2025 02:28:24 +0000
Message-ID: <416311.rc2144087275@nixpkgs.nixlore.dev>
In-Reply-To: <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
References: <416311@nixpkgs.nixlore.dev> <416311.patch.4baddbebedb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416311#discussion_r2144087275
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    pipewire
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "DISTRIBUTOR" "Nixpkgs")
> +    (lib.cmakeFeature "INSTALL_QML_PREFIX" qt6.qtbase.qtQmlPrefix)
> +    (lib.cmakeBool "DISTRIBUTOR_DEBUGINFO_AVAILABLE" true)
> +    (lib.cmakeFeature "GIT_REVISION" "tag-v${version}")

```suggestion
    (lib.cmakeFeature "GIT_REVISION" "tag-v${finalAttrs.version}")
```
