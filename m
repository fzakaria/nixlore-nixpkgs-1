From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Tue, 09 Apr 2024 12:20:47 +0000
Message-ID: <297627.rc1557541862@nixpkgs.nixlore.dev>
In-Reply-To: <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1557541862
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -252,7 +256,28 @@ buildFHSEnv {
> [...]
>    }";
>  
> -  passthru = { inherit davinci; };
> +  passthru = {
> +    inherit davinci;
> +    updateScript = lib.getExe (writeShellApplication {
> +      name = "update-davinci-resolve";
> +      runtimeInputs = [ curl jq yq common-updater-scripts ];

```suggestion
      runtimeInputs = [ curl jq common-updater-scripts ];
```

yq doesn’t seem to be used (some in top-level fn args)
