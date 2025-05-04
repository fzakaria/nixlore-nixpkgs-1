From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] finalmouse-udev-rules: init package
Date: Sun, 04 May 2025 11:58:18 +0000
Message-ID: <404038.rc2072598020@nixpkgs.nixlore.dev>
In-Reply-To: <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
References: <404038@nixpkgs.nixlore.dev> <404038.patch.24234fde08a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404038#discussion_r2072598020
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/finalmouse-udev-rules/package.nix b/pkgs/by-name/fi/finalmouse-udev-rules/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -Dpm644 $src/99-finalmouse.rules $out/lib/udev/rules.d/99-finalmouse.rules
> +  '';
> +
> +  meta = with lib; {

Let's move the `with lib;` to single expression to improve maintainability:
- #208242
