From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsclient-commands: init at unstable-2023-09-22
Date: Tue, 30 Jan 2024 06:28:20 +0000
Message-ID: <276376.rc1470650480@nixpkgs.nixlore.dev>
In-Reply-To: <276376.rc1470289180@nixpkgs.nixlore.dev>
References: <276376@nixpkgs.nixlore.dev> <276376.rc1470289180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276376#discussion_r1470650480
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emacsclient-commands/package.nix b/pkgs/by-name/em/emacsclient-commands/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  vendorHash = "sha256-8oREed2Igz5UvUTDdOFwW5wQQy3H8Xj8epxo6gqnZFA=";
> +
> +  buildInputs = [ gnumake ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    DESTDIR=$out/ make install

make install also does the go build as far as I can tell so I think it's fine, but I might be wrong
