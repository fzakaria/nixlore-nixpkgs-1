From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libguestfs-appliance-debian: init at 1.54.1
Date: Thu, 27 Feb 2025 21:23:58 +0000
Message-ID: <381224.rc1974355604@nixpkgs.nixlore.dev>
In-Reply-To: <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
References: <381224@nixpkgs.nixlore.dev> <381224.patch.256b5aa9b0e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381224#discussion_r1974355604
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-debian/package.nix b/pkgs/by-name/li/libguestfs-appliance-debian/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      libguestfs-make-fixed-appliance $out
> +      ${qemu-utils}/bin/qemu-img convert -f raw -O qcow2 $out/root $out/root.qcow2
> +      mv $out/root.qcow2 $out/root
> +
> +      runHook postBuild
> +    '';
> +
> +    passthru = { inherit debClosures; };

Rebase is required.

With that `libguestfs-appliance-debian` can declare to be compatible with newer `libguestfs` and in `libguestfs-with-appliance` only the variable assignment needs to be changed.
```suggestion
    passthru = {
      inherit debClosures;
      # this v1.52 based appliance is known to work with libguestfs up to 1.54
      # https://github.com/NixOS/nixpkgs/issues/280881
      libguestfsCompatible =
        libguestfs: builtins.compareVersions (lib.versions.majorMinor libguestfs.version) "1.54" <= 0;
    };
```
