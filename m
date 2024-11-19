From: "HannesGitH" <HannesGitH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neohtop: init at 1.1.1
Date: Tue, 19 Nov 2024 09:12:31 +0000
Message-ID: <356826.rc1847950961@nixpkgs.nixlore.dev>
In-Reply-To: <356826.rc1847681602@nixpkgs.nixlore.dev>
References: <356826@nixpkgs.nixlore.dev> <356826.rc1847681602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356826#discussion_r1847950961
X-GitHub-Login: HannesGitH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neohtop/package.nix b/pkgs/by-name/ne/neohtop/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +  cargoRoot = "src-tauri";
> +  cargoLock.lockFile = ./Cargo.lock;
> +  npmDeps = fetchNpmDeps {
> +    inherit src;
> +    hash = "sha256-6FWowWVVeU7U5aM4WGVWv0WmauLv/F4mtSdjNeeF6eQ=";
> +  };
> +  cargoHash = "";

because this does not work (cargo cannot find reqwest and the build fails) I think its related to:
https://github.com/HannesGitH/nixpkgs/blob/c43b2b1ea412767dd01e4354f4ca05ff942df4e4/pkgs/by-name/su/surrealist/package.nix#L52-L57
