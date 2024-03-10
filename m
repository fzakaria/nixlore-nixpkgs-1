From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pathplanner: init at 2024.1.4
Date: Sun, 10 Mar 2024 16:38:24 +0000
Message-ID: <294445.rc1518893629@nixpkgs.nixlore.dev>
In-Reply-To: <294445.patch.9a47b6461b4c@nixpkgs.nixlore.dev>
References: <294445@nixpkgs.nixlore.dev> <294445.patch.9a47b6461b4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294445#discussion_r1518893629
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pathplanner/package.nix b/pkgs/by-name/pa/pathplanner/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = lib.optionals stdenv.isLinux [ util-linux.lib ];
> +
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +  vendorHash = "sha256-ILERA6iUwKJRi3xCUliEFSHJmL+3ojjMyh+QUzpjuzk=";
> +
> +  postInstall = ''
> +    install -Dm444 "${desktopItem}/share/applications/"* -t $out/share/applications/

Consider using `copyDesktopItems`.
