From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrpack-install: init at 0.16.10
Date: Sat, 22 Mar 2025 22:13:35 +0000
Message-ID: <381959.rc2008956930@nixpkgs.nixlore.dev>
In-Reply-To: <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
References: <381959@nixpkgs.nixlore.dev> <381959.patch.a6f2e1f2f148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381959#discussion_r2008956930
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mrpack-install/package.nix b/pkgs/by-name/mr/mrpack-install/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    hash = "sha256-mTAXFK97t10imdICpg0UI4YLF744oscJqoOIBG5GEkc=";
> +  };
> +
> +  vendorHash = "sha256-az+NpP/hCIq2IfO8Bmn/qG3JVypeDljJ0jWg6yT6hks=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

```suggestion
    "-w"
    "-X github.com/nothub/mrpack-install/buildinfo.version=${version}"
    "-X github.com/nothub/mrpack-install/buildinfo.date=1970-01-01T00:00:00Z"
```

Otherwise you get:
```
> mrpack-install version
mrpack-install ?
```

To verify it works you can add
```
doInstallCheck = true;
nativeInstallCheckInputs = [ versionCheckHook ];
versionCheckProgramArg = [ "version" ];
```
