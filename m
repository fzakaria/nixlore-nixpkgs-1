From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cratedb: init at 5.9.5
Date: Thu, 12 Dec 2024 21:59:29 +0000
Message-ID: <359693.rc1882945711@nixpkgs.nixlore.dev>
In-Reply-To: <359693.rc1881388632@nixpkgs.nixlore.dev>
References: <359693@nixpkgs.nixlore.dev> <359693.rc1881388632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359693#discussion_r1882945711
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cratedb/package.nix b/pkgs/by-name/cr/cratedb/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    '';
> +    homepage = "https://cratedb.com/database";
> +    changelog = "https://cratedb.com/docs/crate/reference/en/latest/appendices/release-notes/${version}.html";
> +    license = with lib.licenses; [ asl20 ];
> +    maintainers = with lib.maintainers; [ pluiedev ];
> +    mainProgram = "crate";
> +    # Deps are broken on Darwin
> +    broken = stdenv.hostPlatform.isDarwin;

I think I'm just going to set the platform to `x86_64-linux` only for now
