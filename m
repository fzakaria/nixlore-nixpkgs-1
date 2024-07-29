From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Mon, 29 Jul 2024 19:11:44 +0000
Message-ID: <326358.rc1695740973@nixpkgs.nixlore.dev>
In-Reply-To: <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.patch.38cf715c4d96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1695740973
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pname = "icestudio";
> +  npmDepsHash = "sha256-K90zgKHqNEvjjM20YaXa24J0dGA2MESNvzvsr31AR2Y=";
> +  npmFlags = [
> +    # Use the legacy dependency resolution, with less strict version requirements for transative dependencies
> +    "--legacy-peer-deps"
> +
> +    # We want to avoid call the scripts/postInstall.sh until we copy the collection and app derivation we do that on installPhase.
> +    "--ignore-scripts"

Wrapped comments are more readable:

```suggestion
    # Use the legacy dependency resolution, with less strict version
    # requirements for transative dependencies
    "--legacy-peer-deps"

    # We want to avoid call the scripts/postInstall.sh until we copy the
    # collection and app derivation we do that on installPhase
    "--ignore-scripts"
```
