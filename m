From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Sat, 13 Apr 2024 20:50:00 +0000
Message-ID: <297627.rc1564248586@nixpkgs.nixlore.dev>
In-Reply-To: <297627.rc1545884101@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.rc1545884101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1564248586
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -252,7 +256,28 @@ buildFHSEnv {
> [...]
> +    inherit davinci;
> +    updateScript = lib.getExe (writeShellApplication {
> +      name = "update-davinci-resolve";
> +      runtimeInputs = [ curl jq yq common-updater-scripts ];
> +      text = ''
> +        set -o errexit
> +        drv=pkgs/applications/video/davinci-resolve/default.nix
> +        currentVersion="$(grep -E 'version = "[0-9]+\.[0-9]+\.[0-9]+"' $drv | cut -d '"' -f2)"

I like the approach you are recommending since `nix eval` would be quite a bit longer:
```bash
nix eval --raw -I nixpkgs=./ nixpkgs#davinci-resolve-studio.davinci.version
```
