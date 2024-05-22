From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Wed, 22 May 2024 10:34:26 +0000
Message-ID: <310474.rc1609718720@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.0295652d91b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1609718720
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +      --replace '/opt/todesk' \
> +        "$out/opt/todesk"
> +    echo -e '#!$/bin/sh\nsudo -i -u ''\''$Tuser sh << EOF \n/opt/todesk/bin/ToDesk_Service \nEOF' > $out/opt/todesk/start.sh
> +    chmod +x $out/opt/todesk/start.sh
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

[避免使用`with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
