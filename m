From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-sn76489: init at 1.1.0
Date: Thu, 08 Jan 2026 10:12:21 +0000
Message-ID: <376530.rc2671741686@nixpkgs.nixlore.dev>
In-Reply-To: <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
References: <376530@nixpkgs.nixlore.dev> <376530.patch.2716d54694d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376530#discussion_r2671741686
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "JUCE_COPY_PLUGIN_AFTER_BUILD" false)
> +    "--preset ninja-gcc"
> +  ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
The `patchPhase` itself should never be overriden.
