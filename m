From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parabolic: patch executable paths
Date: Fri, 23 May 2025 22:16:25 +0000
Message-ID: <407695.rc2105483075@nixpkgs.nixlore.dev>
In-Reply-To: <407695.patch.e67aaa327a4d@nixpkgs.nixlore.dev>
References: <407695@nixpkgs.nixlore.dev> <407695.patch.e67aaa327a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407695#discussion_r2105483075
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/parabolic/package.nix b/pkgs/by-name/pa/parabolic/package.nix
> @@ -40,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-B8/e5urhy5tAgHNd/PR3HlNQd0M0CxgC56nArFGlQ9c=";
>    };
>  
> +  patches = [
> +    ./wrap-workaround.patch
> +  ];

I think this would be a better way to go about it, as the larger issue here is https://github.com/NixOS/nixpkgs/issues/308324

This also avoids a full patch file and changing the name of the binary (which is something that may be kinda confusing IMO)

```suggestion
  postPatch = ''
    for file in resources/linux/org.nickvision.tubeconverter.{desktop,service}.in; do
      substituteInPlace "$file" \
        --replace-fail '@CMAKE_INSTALL_FULL_LIBDIR@/@PROJECT_NAME@/' ''
    done
  '';
```
