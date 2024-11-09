From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild-structured-log-viewer: init at 2.2.356
Date: Sat, 09 Nov 2024 11:23:57 +0000
Message-ID: <348353.rc1835343087@nixpkgs.nixlore.dev>
In-Reply-To: <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
References: <348353@nixpkgs.nixlore.dev> <348353.patch.99be9899faf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348353#discussion_r1835343087
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix b/pkgs/by-name/ms/msbuild-structured-log-viewer/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +
> +  passthru.updateScript = writeShellScript "update-${finalAttrs.pname}" ''
> +    ${lib.getExe nix-update}
> +    "$(nix-build -A "$UPDATE_NIX_ATTR_PATH.fetch-deps" --no-out-link)"
> +  '';
> +
> +  meta = {
> +    description = "A rich interactive log viewer app for MSBuild logs";

```suggestion
    description = "Rich interactive log viewer for MSBuild logs";
```
