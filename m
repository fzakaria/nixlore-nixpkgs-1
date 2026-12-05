From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thrive: init at 1.6.0
Date: Sat, 05 Dec 2026 16:30:56 +0000
Message-ID: <521762.rc4812014967@nixpkgs.nixlore.dev>
In-Reply-To: <521762.rc4810509239@nixpkgs.nixlore.dev>
References: <521762@nixpkgs.nixlore.dev> <521762.rc4810509239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521762#discussion_r4812014967
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205163056.BuJdx3GLzuzgRNv-5PVCJ6ANyW62Ze9yN_J-7a4UJl8@z>

> diff --git a/pkgs/by-name/th/thrive/package.nix b/pkgs/by-name/th/thrive/package.nix
> @@ -0,0 +1,358 @@
> [...]
> +          godot --headless --export-release "${exportPreset}" "builds/${exportOutput}" ${lib.optionalString isDarwin "&& ouch --yes decompress builds/Thrive.zip --dir builds"}
> +
> +          # .NET's DllImport resolves against filesystem paths, not the PCK.
> +          # Collect all platform native libraries from the build tree and create
> +          # unadorned symlinks so DllImport("thrive_native") etc. work.
> +          mkdir --parents builds/native
> +
> +          nativeExtension=${if isLinux then "so" else "dylib"}

wonderous
