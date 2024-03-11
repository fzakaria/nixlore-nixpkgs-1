From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stripzip-rs: init at 0.0.2, canonicalize-jars-hook: use stripzip-rs, canonicalize-jar: remove
Date: Mon, 11 Mar 2024 15:15:17 +0000
Message-ID: <286805.rc1519895154@nixpkgs.nixlore.dev>
In-Reply-To: <286805.rc1519865394@nixpkgs.nixlore.dev>
References: <286805@nixpkgs.nixlore.dev> <286805.rc1519865394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286805#discussion_r1519895154
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stripzip-rs/package.nix b/pkgs/by-name/st/stripzip-rs/package.nix
> @@ -0,0 +1,23 @@
> [...]
> +    hash = "sha256-uCHpnvbqFCs3g1ENxEwKspRuTH99QJGimZSo2XPiJGQ=";
> +  };
> +
> +  cargoHash = "sha256-H/oKxRVpX5SIkGpQ0IKkVHpjLXRmGCUuNp9v+wjKQq8=";
> +
> +  meta = {
> +    description = "A tool which removes metadata and unnecessary entries from ZIP archives.";
> +    homepage = "https://github.com/TomaSajt/stripzip-rs";

That tool struggles when there are extra unknown headers on an entry, which causes it to crash. It even has a comment in the code that it's too hard to implement. The rust `zip` package seems to handle it fine.
