From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portmaster: init at 1.6.18; nixos/portmaster: init module
Date: Mon, 05 Aug 2024 16:51:08 +0000
Message-ID: <264454.rc1704395287@nixpkgs.nixlore.dev>
In-Reply-To: <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
References: <264454@nixpkgs.nixlore.dev> <264454.patch.614c4028226b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264454#discussion_r1704395287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portmaster/package.nix b/pkgs/by-name/po/portmaster/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  vendorHash = "sha256-/sxjCSPhsZZwQv7w1bKiBoBnS7jozJIbyu8S64TOe4Q=";
> +
> +  runtimeDependencies = [ iptables ];
> +
> +  postPatch = ''
> +    substituteInPlace service/updates/main.go --replace 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace service/updates/main.go \
      --replace-fail 'DisableSoftwareAutoUpdate = false' 'DisableSoftwareAutoUpdate = true'
  '';
```
