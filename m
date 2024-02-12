From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-ganesha: add tools output for mount.9P helper
Date: Mon, 12 Feb 2024 15:56:38 +0000
Message-ID: <287706.rc1486388248@nixpkgs.nixlore.dev>
In-Reply-To: <287706.r1875574159@nixpkgs.nixlore.dev>
References: <287706@nixpkgs.nixlore.dev> <287706.r1875574159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287706#discussion_r1486388248
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nf/nfs-ganesha-mount-9P/package.nix b/pkgs/by-name/nf/nfs-ganesha-mount-9P/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    sed -i 's|/bin/mount|/usr/bin/env mount|g' mount.9P

```suggestion
    subsittuteInPlace src/tools/mount.9P --replace "/bin/mount" "/usr/bin/env mount"
```
Should also go into the `postPatch` phase.
