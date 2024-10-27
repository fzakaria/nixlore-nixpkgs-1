From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worldpainter: init at 2.23.2
Date: Sun, 27 Oct 2024 09:08:40 +0000
Message-ID: <323644.rc1818017676@nixpkgs.nixlore.dev>
In-Reply-To: <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
References: <323644@nixpkgs.nixlore.dev> <323644.patch.e14a65219276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323644#discussion_r1818017676
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/worldpainter/package.nix b/pkgs/by-name/wo/worldpainter/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/{bin,lib,.install4j/user}
> +
> +    install -Dm644 bin/*        "$out/bin/"
> +    install -Dm644 lib/*        "$out/lib/"
> +    install -Dm644 *.vmoptions  "$out/"
> +    install -Dm755 worldpainter "$out/"
> +    install -Dm755 wpscript     "$out/"

Usually binaries are put in `$out/bin`
