From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blivet-gui: init at 2.5.0
Date: Thu, 07 Nov 2024 09:20:12 +0000
Message-ID: <276662.rc1832331615@nixpkgs.nixlore.dev>
In-Reply-To: <276662.rc1832297732@nixpkgs.nixlore.dev>
References: <276662@nixpkgs.nixlore.dev> <276662.rc1832297732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276662#discussion_r1832331615
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blivet-gui/package.nix b/pkgs/by-name/bl/blivet-gui/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rev = version;
> +    hash = "sha256-fKd2Vj8clZ6Q7bZipfN5umyMW2rBXMUnpAuDE70p67U=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace blivetgui/gui_utils.py --replace /usr/share $out/share
> +    substituteInPlace blivet-gui --replace "pkexec blivet-gui-daemon" "pkexec $out/bin/blivet-gui-daemon"
> +    substituteInPlace blivet-gui --replace "pkexec" "${pkexecPath}"

Done, thanks.
