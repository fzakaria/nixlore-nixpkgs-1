From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Mon, 01 Apr 2024 01:29:40 +0000
Message-ID: <297627.rc1545884344@nixpkgs.nixlore.dev>
In-Reply-To: <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev> <297627.patch.e11b9dd5fda5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#discussion_r1545884344
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
> @@ -252,7 +256,28 @@ buildFHSEnv {
> [...]
> +    updateScript = lib.getExe (writeShellApplication {
> +      name = "update-davinci-resolve";
> +      runtimeInputs = [ curl jq yq common-updater-scripts ];
> +      text = ''
> +        set -o errexit
> +        drv=pkgs/applications/video/davinci-resolve/default.nix
> +        currentVersion="$(grep -E 'version = "[0-9]+\.[0-9]+\.[0-9]+"' $drv | cut -d '"' -f2)"
> +        downloadsJSON="$(curl -s https://www.blackmagicdesign.com/api/support/us/downloads.json)"

Make fail here instead of later if request fails. Plus prefer long args (applies to other uses of less-common short args).

```suggestion
        downloadsJSON="$(curl --fail --silent https://www.blackmagicdesign.com/api/support/us/downloads.json)"
```
