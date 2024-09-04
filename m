From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runiq: 2.0.0 -> 2.0.0-unstable-2024-08-19
Date: Wed, 04 Sep 2024 10:18:02 +0000
Message-ID: <338346.rc1743468843@nixpkgs.nixlore.dev>
In-Reply-To: <338346.patch.88838fb86c7a@nixpkgs.nixlore.dev>
References: <338346@nixpkgs.nixlore.dev> <338346.patch.88838fb86c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338346#discussion_r1743468843
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/runiq/default.nix b/pkgs/tools/text/runiq/default.nix
> @@ -1,15 +1,21 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-WSMV0GNKNckN9uSPN647iDloGkNtaKcrZbeyglUappc=";
> +  cargoLock.lockFile = ./Cargo.lock;
> +
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';

Why do we need this, if the point of updating to an unstable version is that upstream has already fixed the problem?
