From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 27 Feb 2025 16:52:05 +0000
Message-ID: <383882.rc1973983153@nixpkgs.nixlore.dev>
In-Reply-To: <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev> <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#discussion_r1973983153
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
> @@ -19,36 +20,52 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>    setupPyBuildFlags = [ "-i" ];
>  
>    preBuild = ''
>      export SEPOL="${lib.getLib libsepol}/lib/libsepol.a"
>    '';
>  
> +  preCheck = ''
> +    export CHECKPOLICY=${checkpolicy}/bin/checkpolicy

```suggestion
    export CHECKPOLICY=${lib.getExe checkpolicy}
```
