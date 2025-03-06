From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Thu, 06 Mar 2025 08:33:12 +0000
Message-ID: <383882.rc1982916005@nixpkgs.nixlore.dev>
In-Reply-To: <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev> <383882.patch.6c9e33016810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#discussion_r1982916005
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/setools/package.nix b/pkgs/by-name/se/setools/package.nix
> @@ -19,36 +23,54 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  meta = with lib; {
> +  preCheck = ''
> +    export CHECKPOLICY=${lib.getExe checkpolicy}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
This is the default for any package using `buildPython{Application,Package}`.
