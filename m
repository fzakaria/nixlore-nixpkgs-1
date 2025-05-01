From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: add darwin support
Date: Thu, 01 May 2025 18:27:02 +0000
Message-ID: <383835.rc2070625928@nixpkgs.nixlore.dev>
In-Reply-To: <383835.patch.2c14a3e73eb5@nixpkgs.nixlore.dev>
References: <383835@nixpkgs.nixlore.dev> <383835.patch.2c14a3e73eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383835#discussion_r2070625928
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-compass/darwin.nix b/pkgs/by-name/mo/mongodb-compass/darwin.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p "$out/Applications/${appName}" "$out/bin"
> +
> +    # Copy the unzipped app bundle into the Applications folder.
> +    cp -R . "$out/Applications/${appName}"
> +
> +    # Create a launcher script that opens the app.
> +    cat > "$out/bin/${pname}" << EOF
> +    #!${stdenvNoCC.shell}

```suggestion
    #!${runtimeShell}
```
