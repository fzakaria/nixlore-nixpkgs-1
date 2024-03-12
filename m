From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idb-companion: init at 1.1.8
Date: Tue, 12 Mar 2024 17:22:45 +0000
Message-ID: <290932.rc1521857911@nixpkgs.nixlore.dev>
In-Reply-To: <290932.patch.94e2f842c512@nixpkgs.nixlore.dev>
References: <290932@nixpkgs.nixlore.dev> <290932.patch.94e2f842c512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290932#discussion_r1521857911
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idb-companion/package.nix b/pkgs/by-name/id/idb-companion/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    tar -xzf $src
> +
> +    runHook postUnpack
> +  '';

To be confirmed, but I don't think this phase is necessary. Can you check removing it?
