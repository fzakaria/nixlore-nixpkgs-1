From: "bugarela" <bugarela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quint: init at 0.25.1
Date: Sun, 08 Jun 2025 22:52:21 +0000
Message-ID: <414584.rc2134847012@nixpkgs.nixlore.dev>
In-Reply-To: <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
References: <414584@nixpkgs.nixlore.dev> <414584.patch.0bc7143c2c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414584#discussion_r2134847012
X-GitHub-Login: bugarela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quint/package.nix b/pkgs/by-name/qu/quint/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "quint";
> +  version = quintVersion;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ jre ];

I was pretty sure we needed it in order to run Apalache, which is a `jar` and needs the JVM. I just tried removing it and it still works, but I don't understand why. I can be testing it wrong tho.
