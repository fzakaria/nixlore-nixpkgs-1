From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] piped: init
Date: Thu, 11 Jul 2024 16:15:40 +0000
Message-ID: <326238.rc1674307643@nixpkgs.nixlore.dev>
In-Reply-To: <326238.patch.805fb5c318e5@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev> <326238.patch.805fb5c318e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238#discussion_r1674307643
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piped-backend/package.nix b/pkgs/by-name/pi/piped-backend/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  mitmCache = gradle.fetchDeps {
> +    inherit pname;
> +    data = ./deps.json;
> +  };
> +  passthru.updateDeps = gradle.updateDeps { inherit pname; };
> +  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=master" ]; };

nix-update-script isn't enough here, as it doesn't update deps.json. Here's a working example for a different package:

```nix
passthru.updateScript = _experimental-update-script-combinators.sequence [
  (gitUpdater { rev-prefix = "v"; } // { attrPath = pname; })
  finalAttrs.passthru.updateDeps
];
```
