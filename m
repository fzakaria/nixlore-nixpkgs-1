From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Thu, 31 Oct 2024 14:41:18 +0000
Message-ID: <350741.rc1824596367@nixpkgs.nixlore.dev>
In-Reply-To: <350741@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1824596367
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cbconvert/default.nix b/pkgs/applications/graphics/cbconvert/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      install -D --mode=0644 dist/linux/flatpak/io.github.gen2brain.cbconvert.metainfo.xml $out/share/metainfo/cbconvert.metainfo.xml
> +    '';
> +
> +    postFixup = ''
> +      substituteInPlace $out/share/applications/cbconvert.desktop \
> +        --replace-fail "Exec=cbconvert-gui" "Exec=$out/bin/cbconvert-gui"
> +      substituteInPlace $out/share/thumbnailers/cbconvert.thumbnailer \
> +        --replace-fail "=cbconvert" "=$out/bin/cbconvert"

Do not replace these values. #308324
