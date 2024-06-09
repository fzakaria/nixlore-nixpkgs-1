From: "0x61nas" <0x61nas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpp2plantuml: init at 0.8.5
Date: Sun, 09 Jun 2024 23:26:33 +0000
Message-ID: <317820.rc1632419019@nixpkgs.nixlore.dev>
In-Reply-To: <317820.patch.56accda6ffa4@nixpkgs.nixlore.dev>
References: <317820@nixpkgs.nixlore.dev> <317820.patch.56accda6ffa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317820#discussion_r1632419019
X-GitHub-Login: 0x61nas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpp2plantuml/package.nix b/pkgs/by-name/hp/hpp2plantuml/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "hpp2plantuml"
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    pytest
> +  ];
> +
> +  meta = with lib; {

could you avoid using `with lib` here because it is a problematic anti-pattern, refer to: https://github.com/NixOS/nixpkgs/issues/208242
