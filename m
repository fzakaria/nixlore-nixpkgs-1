From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot-desktop: init at 1.13.1
Date: Tue, 18 Feb 2025 22:31:13 +0000
Message-ID: <374463.rc1960683340@nixpkgs.nixlore.dev>
In-Reply-To: <374463.rc1959801469@nixpkgs.nixlore.dev>
References: <374463@nixpkgs.nixlore.dev> <374463.rc1959801469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374463#discussion_r1960683340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocelot-desktop/package.nix b/pkgs/by-name/oc/ocelot-desktop/package.nix
> @@ -0,0 +1,147 @@
> [...]
> +    description = "An advanced OpenComputers emulator";
> +    homepage = "https://ocelot.fomalhaut.me/desktop";
> +    changelog = "https://gitlab.com/cc-ru/ocelot/ocelot-desktop/-/releases/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    mainProgram = "ocelot-desktop";
> +    platforms = with lib.platforms; linux ++ darwin;
> +    # (unable to test on darwin so haven't even tried to make it work)
> +    broken = stdenv.hostPlatform.isDarwin;

If I may,
```nix
badPlatforms = [
  # missing compatible lwjgl.dylib
  "aarch64-darwin"
];
```
