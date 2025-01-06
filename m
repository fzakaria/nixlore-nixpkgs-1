From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrizer: init at 0.1
Date: Mon, 06 Jan 2025 02:44:16 +0000
Message-ID: <371093.rc1903549543@nixpkgs.nixlore.dev>
In-Reply-To: <371093.patch.f744c156d887@nixpkgs.nixlore.dev>
References: <371093@nixpkgs.nixlore.dev> <371093.patch.f744c156d887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371093#discussion_r1903549543
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrizer/package.nix b/pkgs/by-name/xr/xrizer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --replace-fail 'features = ["static"]' 'features = ["linked"]'
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/xrizer/bin/linux64
> +    ln -s "$out/lib/libxrizer.so" "$out/lib/xrizer/bin/linux64/vrclient.so"
> +  '';
> +

`passthru.updateScript = nix-update-script {};`
