From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorgrind: init at 0-unstable-2016-07-05
Date: Wed, 12 Jun 2024 20:10:15 +0000
Message-ID: <319261.rc1637019167@nixpkgs.nixlore.dev>
In-Reply-To: <319261.patch.b2009235f917@nixpkgs.nixlore.dev>
References: <319261@nixpkgs.nixlore.dev> <319261.patch.b2009235f917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319261#discussion_r1637019167
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorgrind/package.nix b/pkgs/by-name/co/colorgrind/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "6b68367c9713075a40c6719cb24217e9437ffa74";
> +    hash = "sha256-KVR2IeoAkaTXDjEndPvrKUzOf4Zkha20vcH4TTJqXfM=";
> +  };
> +
> +  installPhase =
> +    ''
> +      install -Dm755 -t $out/bin colorgrind
> +      substituteInPlace $out/bin/colorgrind \

if perl is added to buildInputs then shebang will be patched automatically in fixPhase
