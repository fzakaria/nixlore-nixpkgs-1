From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfs-ganesha: add tools output for mount.9P helper
Date: Sun, 18 Feb 2024 13:25:14 +0000
Message-ID: <287706.rc1493766511@nixpkgs.nixlore.dev>
In-Reply-To: <287706.patch.7ea8d2b2bef1@nixpkgs.nixlore.dev>
References: <287706@nixpkgs.nixlore.dev> <287706.patch.7ea8d2b2bef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287706#discussion_r1493766511
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nfs-ganesha/default.nix b/pkgs/servers/nfs-ganesha/default.nix
> @@ -43,16 +44,25 @@ stdenv.mkDerivation rec {
> [...]
> +  '';
> +
>    postFixup = ''
>      patchelf --add-rpath $out/lib $out/bin/ganesha.nfsd
>    '';
>  
> +  postInstall = ''
> +    install -Dm755 $src/src/tools/mount.9P $tools/sbin/mount.9P

```suggestion
    install -Dm755 $src/src/tools/mount.9P $tools/bin/mount.9P
```
nix map `sbin`  directly back to bin. Better install it directly into `bin`
