From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zxtune: init at r5054
Date: Sun, 19 Nov 2023 19:01:21 +0000
Message-ID: <265519.rc1398476486@nixpkgs.nixlore.dev>
In-Reply-To: <265519.r1738705531@nixpkgs.nixlore.dev>
References: <265519@nixpkgs.nixlore.dev> <265519.r1738705531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265519#discussion_r1398476486
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zxtune/default.nix b/pkgs/applications/audio/zxtune/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  '';
> +
> +  # Only wrap the gui
> +  dontWrapQtApps = true;
> +  preFixup = lib.optionalString withQt ''
> +    wrapQtApp "$out/bin/zxtune-qt"
> +  '';
> +

```suggestion

  passthru.updateScript = nix-update-script {
    attrPath = "zxtune";
    extraArgs = [ "--version-regex" "r(.*)" ];
  };

```
