From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghostty: add wrapper with configuration
Date: Thu, 20 Feb 2025 15:27:23 +0000
Message-ID: <383645.rc1963799607@nixpkgs.nixlore.dev>
In-Reply-To: <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
References: <383645@nixpkgs.nixlore.dev> <383645.patch.24f9932d295a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383645#discussion_r1963799607
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
> @@ -1,199 +1,37 @@
> [...]
> +if settings == { } then
> +  ghostty-unwrapped
> +else
> +  writeShellApplication {
> +    name = "ghostty";
> +
> +    derivationArgs = {
> +      inherit (ghostty-unwrapped) pname version meta;

```suggestion
symlinkJoin {
  inherit (ghostty-unwrapped) pname version outputs;
  
  paths = [ ghostty-unwrapped ];
  
  nativeBuildInputs = [
    makeBinaryWrapper
    versionCheckHook
  ] ++ lib.optionals (ghostty-unwrapped.appRuntime == "gtk") [ wrapGAppsHook4 ];
  
  versionCheckProgramArg = [ "--version" ];
```
