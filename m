From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] package-version-server: init at 0.0.7
Date: Sun, 05 Jan 2025 14:24:50 +0000
Message-ID: <353527.rc1903281532@nixpkgs.nixlore.dev>
In-Reply-To: <353527.patch.4c70d33f9785@nixpkgs.nixlore.dev>
References: <353527@nixpkgs.nixlore.dev> <353527.patch.4c70d33f9785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353527#discussion_r1903281532
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [ openssl ];
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  doCheck = false;

```suggestion
  doCheck = lib.versionOlder version "0.0.8";
```
Opened https://github.com/zed-industries/package-version-server/pull/2.

Though I am not sure why they don't run their tests...
