From: "Sobte" <Sobte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windows11-fonts: init at 10.0.26100.1742-3, windows10-fonts: init at 10.0.19045.2006-1
Date: Tue, 28 May 2024 17:18:11 +0000
Message-ID: <315274.rc1617653510@nixpkgs.nixlore.dev>
In-Reply-To: <315274.rc1617134184@nixpkgs.nixlore.dev>
References: <315274@nixpkgs.nixlore.dev> <315274.rc1617134184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315274#discussion_r1617653510
X-GitHub-Login: Sobte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/windows-fonts/default.nix b/pkgs/data/fonts/windows-fonts/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +          name: fonts:
> +          nameValuePair (name) (builtins.concatStringsSep " " (map (font: "Windows/Fonts/" + font) fonts))
> +        ) languageFonts;
> +    in
> +    stdenvNoCC.mkDerivation {
> +      inherit pname version desc;
> +
> +      src = fetchurl { inherit url sha256; };

Tks, I have added
