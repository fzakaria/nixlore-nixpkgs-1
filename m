From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-jmx-javaagent: init at 0.20.0
Date: Fri, 24 May 2024 10:52:20 +0000
Message-ID: <311908.rc1613283891@nixpkgs.nixlore.dev>
In-Reply-To: <311908.patch.3ea9dd816eaf@nixpkgs.nixlore.dev>
References: <311908@nixpkgs.nixlore.dev> <311908.patch.3ea9dd816eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311908#discussion_r1613283891
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix b/pkgs/by-name/pr/prometheus-jmx-javaagent/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp $src $out/lib/$jarName
> +  '';
> +
> +  meta = with lib; {

[Avoid `with lib;`](https://github.com/NixOS/nixpkgs/issues/208242)
