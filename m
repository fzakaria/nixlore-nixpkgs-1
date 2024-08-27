From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: add mac bin
Date: Tue, 27 Aug 2024 10:29:38 +0000
Message-ID: <337659.rc1732581514@nixpkgs.nixlore.dev>
In-Reply-To: <337659.patch.5b2a682a730e@nixpkgs.nixlore.dev>
References: <337659@nixpkgs.nixlore.dev> <337659.patch.5b2a682a730e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337659#discussion_r1732581514
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/linux.nix b/pkgs/applications/video/obs-studio/linux.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +    # Link libcef again after patchelfing other libs
> +    ln -s ${libcef}/lib/* $out/lib/obs-plugins/
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = meta // {

```suggestion
  meta = {
    inherit (meta) description longDescription homepage;
    platforms = [ "x86_64-linux" "i686-linux" "aarch64-linux" ];
```
otherwise `meta.position` breaks
