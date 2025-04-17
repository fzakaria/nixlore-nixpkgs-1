From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] adbforwarder: init at 1.4.0
Date: Thu, 17 Apr 2025 04:45:41 +0000
Message-ID: <396783.rc2048221754@nixpkgs.nixlore.dev>
In-Reply-To: <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
References: <396783@nixpkgs.nixlore.dev> <396783.patch.5af202742b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396783#discussion_r2048221754
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adbforwarder/package.nix b/pkgs/by-name/ad/adbforwarder/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    # Link the system adb into the expected location
> +    ln -sf ${android-tools}/bin/adb $out/share/${pname}/adb/platform-tools/adb
> +
> +    # Create a wrapper script in $out/bin which will be in PATH
> +    makeWrapper $out/share/${pname}/ADBForwarder $out/bin/adbforwarder \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
> +      --prefix PATH : ${lib.makeBinPath [ android-tools ]}

So you used 3 methods to make adb available:

1. propagate android-tools
2. wrap with PATH
3. link it into expected path

Only 1 is needed I guess?
