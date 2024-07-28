From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 11:34:45 +0000
Message-ID: <310474.rc1694227068@nixpkgs.nixlore.dev>
In-Reply-To: <310474.rc1694224923@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.rc1694224923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1694227068
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +    mkdir "$out"
> +    cp -r todesk-src/* "$out"
> +    mv "$out/opt/todesk/bin" "$out/bin"
> +    # todesk puts their config into /opt/todesk, however we haven't got this. So we just use bubblewrap to create a correct /opt/todesk for todesk
> +    echo "#! ${bash}/bin/bash -e" > "$out/bin/ToDesk-Wrap"
> +    echo "if [ ! -d /var/lib/todesk ]; then">> "$out/bin/ToDesk-Wrap"
> +    echo "mkdir /var/lib/todesk" >> "$out/bin/ToDesk-Wrap"
> +    echo "fi">> "$out/bin/ToDesk-Wrap"

You could use `let .. in` to write a shell script in the `let` instruction to clean up these `echo` statements. However `writeShellScript` works just as well to remove all those `echo` statements
