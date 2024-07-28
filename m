From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Sun, 28 Jul 2024 11:29:49 +0000
Message-ID: <310474.rc1694226208@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1694226208
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,173 @@
> [...]
> +                --symlink usr/bin /sbin \
> +                --ro-bind-try \$XAUTHORITY \$XAUTHORITY /opt/todesk/bin/ToDesk  ">> "$out/bin/ToDesk-Wrap"
> +
> +    chmod +x "$out/bin/ToDesk-Wrap"
> +    echo "#! ${bash}/bin/bash -e" > "$out/bin/ToDeskService-Wrap"
> +    echo "if [ ! -d /var/lib/todesk ]; then">> "$out/bin/ToDeskService-Wrap"
> +    echo "mkdir /var/lib/todesk && chmod 777 /var/lib/todesk" >> "$out/bin/ToDeskService-Wrap"
> +    echo "fi">> "$out/bin/ToDeskService-Wrap"

```suggestion
```
Don't do this. Don't write to system directories from the wrapper script
