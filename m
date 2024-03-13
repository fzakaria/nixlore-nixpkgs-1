From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gambit-project: init at 16.1.1
Date: Wed, 13 Mar 2024 22:45:22 +0000
Message-ID: <282756.rc1523996686@nixpkgs.nixlore.dev>
In-Reply-To: <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
References: <282756@nixpkgs.nixlore.dev> <282756.patch.c49cfc7bee7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282756#discussion_r1523996686
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gambit-project/package.nix b/pkgs/by-name/ga/gambit-project/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs =
> +    lib.optional withGui wxGTK31
> +    ++ lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Cocoa;
> +
> +  strictDeps = true;
> +
> +  configureFlags = lib.optional (!withGui) "--disable-gui";

```suggestion
  configureFlags = [
    (lib.enableFeature withGui "gui")
  ];
```
