From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-vackup: init at 0-unstable-2024-11-01
Date: Mon, 03 Mar 2025 09:05:06 +0000
Message-ID: <385023.rc1977120964@nixpkgs.nixlore.dev>
In-Reply-To: <385023.rc1974491123@nixpkgs.nixlore.dev>
References: <385023@nixpkgs.nixlore.dev> <385023.rc1974491123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385023#discussion_r1977120964
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-vackup/package.nix b/pkgs/by-name/do/docker-vackup/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    hash = "sha256-/iMQNnkRNTMiw+E6Wv/WatRB0DnapOVWqqszluUFed4=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  patchPhase = ''
> +    substituteInPlace vackup --replace-fail "/bin/bash" "${lib.getExe bash}"
> +  '';

@liberodark i am not sure i understand what you are saying. I think i understand what @GaetanLepage is asking, `patchShebangs` should be equivalent to `--replace-fail "/bin/bash" "${lib.getExe bash}`
