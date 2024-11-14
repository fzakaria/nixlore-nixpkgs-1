From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pathplanner: init at 2024.1.4
Date: Thu, 14 Nov 2024 16:54:17 +0000
Message-ID: <294445.rc1842584670@nixpkgs.nixlore.dev>
In-Reply-To: <294445.patch.9a47b6461b4c@nixpkgs.nixlore.dev>
References: <294445@nixpkgs.nixlore.dev> <294445.patch.9a47b6461b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294445#discussion_r1842584670
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "mjansen4857";
> +    repo = "pathplanner";
> +    rev = "v${version}";
> +    hash = "sha256-ILERA6iUwKJRi3xCUliEFSHJmL+3ojjMyh+QUzpjuzk=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = lib.optionals stdenv.isLinux [ util-linux.lib ];

```suggestion
  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ util-linux.lib ];
```
