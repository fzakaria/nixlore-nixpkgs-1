From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtgreet: init at 2.0.1
Date: Mon, 26 Feb 2024 19:33:59 +0000
Message-ID: <291531.rc1503190251@nixpkgs.nixlore.dev>
In-Reply-To: <291531.patch.e760109b8ac7@nixpkgs.nixlore.dev>
References: <291531@nixpkgs.nixlore.dev> <291531.patch.e760109b8ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291531#discussion_r1503190251
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dfl/ipc.nix b/pkgs/development/libraries/dfl/ipc.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  mesonFlags = [
> +    "-Duse_qt_version=qt6"
> +  ];

you could also use `mesonFlags = [ (lib.mesonOption "use_qt_version" "qt6") ];` to enable the qt6, i dont know which i like more, but the suggested feels kind of integrated into nix world by using its functions,
