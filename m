From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: build from source
Date: Wed, 18 Jun 2025 10:58:49 +0000
Message-ID: <417048.rc2154307920@nixpkgs.nixlore.dev>
In-Reply-To: <417048@nixpkgs.nixlore.dev>
References: <417048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417048#discussion_r2154307920
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joplin-desktop/source/package.nix b/pkgs/by-name/jo/joplin-desktop/source/package.nix
> @@ -0,0 +1,217 @@
> [...]
> +        cp "$patch" "$out"
> +      else
> +        # create an empty patch file if it doesn't exist – can't check this from Nix code without IFD
> +        touch "$out"
> +      fi
> +    '';
> +
> +  getDefaultPlugins = map (plugin: callPackage (buildPlugin plugin) { });

suggestion: following the suggestion above, I think this call should be slightly adapted:

```suggestion
  getDefaultPlugins = map (callPackage buildPlugin);
```
