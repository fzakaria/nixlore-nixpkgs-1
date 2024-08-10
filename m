From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.29.0 -> 2.29.1
Date: Sat, 10 Aug 2024 11:17:34 +0000
Message-ID: <333637.rc1712626323@nixpkgs.nixlore.dev>
In-Reply-To: <333637.patch.2b76c55b110c@nixpkgs.nixlore.dev>
References: <333637@nixpkgs.nixlore.dev> <333637.patch.2b76c55b110c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333637#discussion_r1712626323
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dua/default.nix b/pkgs/tools/misc/dua/default.nix
> @@ -7,21 +7,23 @@
> [...]
>        rm -r $out/tests/fixtures
>      '';
>    };
>  
> -  cargoHash = "sha256-qn1QDiYHcygomOFwFEy00wsMykrQ9/84Ed4nAUTlA1k=";
> +  cargoPatches = [ ./add-cargo-lock.patch ];
> +
> +  cargoHash = "sha256-Km8I5t6xDaCYn4Z8v7LLDtX4sk89iqnliECPiV7Ed5o=";

The Nixpkgs manual suggests doing it like this, which avoids generating a patch file and updating the hash every time:
```suggestion
  cargoLock.lockFile = ./Cargo.lock;

  postPatch = ''
    ln -s ${./Cargo.lock} Cargo.lock
  '';
```
