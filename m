From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-periphery: init at 2.4.2
Date: Fri, 26 Jan 2024 22:18:00 +0000
Message-ID: <282375.rc1468197894@nixpkgs.nixlore.dev>
In-Reply-To: <282375.rc1460640196@nixpkgs.nixlore.dev>
References: <282375@nixpkgs.nixlore.dev> <282375.rc1460640196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282375#discussion_r1468197894
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-periphery/package.nix b/pkgs/by-name/c-/c-periphery/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace src/libperiphery.pc.in \
> +      --replace '=''${prefix}/' '=' \
> +      --replace '=''${exec_prefix}/' '='
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];

The advantages of reduction are still there even in the case of static builds.
Also it provides pkgconfig files, another reason to split.
