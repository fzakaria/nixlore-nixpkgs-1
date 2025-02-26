From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roomarranger: init at 10.0.1
Date: Wed, 26 Feb 2025 19:34:45 +0000
Message-ID: <384740.rc1972264496@nixpkgs.nixlore.dev>
In-Reply-To: <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
References: <384740@nixpkgs.nixlore.dev> <384740.patch.d6521f550362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384740#discussion_r1972264496
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roomarranger/package.nix b/pkgs/by-name/ro/roomarranger/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    cp -r rooarr-setup/rooarr-bin/* $out/lib/
> +
> +    # Remove bundled Qt libraries
> +    rm -f $out/lib/libQt6*.so*
> +
> +    # Create a wrapper script to set LD_LIBRARY_PATH correctly
> +    makeWrapper $out/lib/RoomArranger $out/bin/roomarranger \
> +    --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}

```suggestion
    ln -s $out/lib/RoomArranger $out/bin/roomarranger
```

The package still runs fine without this.
