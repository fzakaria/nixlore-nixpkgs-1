From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier: init at 1.2.3
Date: Thu, 05 Sep 2024 14:51:23 +0000
Message-ID: <339616.rc1745699870@nixpkgs.nixlore.dev>
In-Reply-To: <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
References: <339616@nixpkgs.nixlore.dev> <339616.patch.c65e2f7d280c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339616#discussion_r1745699870
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-9wAGUVYKz7+Q8y+dmay8pEZnv7PikzuAoas/h5T3sLE=";
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  buildNoDefaultFeatures = stdenv.isMips;
> +  buildFeatures = lib.optional stdenv.isMips [ "mips" ] ++ lib.optional withQuic [ "quic" ];

```suggestion
  buildFeatures = lib.optional stdenv.isMips "mips" ++ lib.optional withQuic "quic";
```
Are you sure you want exactly `[ ["mips"] ["quic"] ]`?
