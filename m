From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-periphery: init at 2.4.2
Date: Sat, 20 Jan 2024 20:19:21 +0000
Message-ID: <282375.rc1460648540@nixpkgs.nixlore.dev>
In-Reply-To: <282375.rc1460640196@nixpkgs.nixlore.dev>
References: <282375@nixpkgs.nixlore.dev> <282375.rc1460640196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282375#discussion_r1460648540
X-GitHub-Login: h7x4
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

It would split the output into one with headers and one with lib. I guess most of the packages that would require the headers would need the binary as well though, so I'm not sure how needed it is?
