From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Tue, 18 Mar 2025 07:53:36 +0000
Message-ID: <389441.rc2000406946@nixpkgs.nixlore.dev>
In-Reply-To: <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
References: <389441@nixpkgs.nixlore.dev> <389441.patch.3e9bf474d456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389441#discussion_r2000406946
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    gobject-introspection
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    libappindicator

```suggestion
    bash
    libappindicator
```
`pmctl` is a bash script. At the moment it runs via `#!/usr/bin/env bash`. Put bash here to use nixpkgs' bash instead.
