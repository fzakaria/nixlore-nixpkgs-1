From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergogen: init at 4.1.0
Date: Sat, 05 Apr 2025 18:10:28 +0000
Message-ID: <393730.rc2029937622@nixpkgs.nixlore.dev>
In-Reply-To: <393730.patch.4f5e15251434@nixpkgs.nixlore.dev>
References: <393730@nixpkgs.nixlore.dev> <393730.patch.4f5e15251434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393730#discussion_r2029937622
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/er/ergogen/package.nix b/pkgs/by-name/er/ergogen/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  npmDepsHash = "sha256-BQbf/2lWLYnrSjwWjDo6QceFyR+J/vhDcVgCaytGfl0=";
> +  makeCacheWritable = true;
> +  dontNpmBuild = true;
> +  npmPackFlags = [ "--ignore-scripts" ];
> +  NODE_OPTIONS = "--openssl-legacy-provider";
> +  doInstallCheck = true;
> +  nativeInstallCheck = [ versionCheckHook ];
> +  passthru.updateScript = nix-update-script { };

spacing these out would be good for readability 
```suggestion
  npmDepsHash = "sha256-BQbf/2lWLYnrSjwWjDo6QceFyR+J/vhDcVgCaytGfl0=";
  
  makeCacheWritable = true;
  dontNpmBuild = true;
  npmPackFlags = [ "--ignore-scripts" ];
  NODE_OPTIONS = "--openssl-legacy-provider";
  
  doInstallCheck = true;
  nativeInstallCheck = [ versionCheckHook ];
  
  passthru.updateScript = nix-update-script { };
```
