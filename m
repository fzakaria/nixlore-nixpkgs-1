From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xz-after-bootstrap: init at & 5.6.4 add to release blockers
Date: Thu, 20 Mar 2025 22:19:28 +0000
Message-ID: <391569.rc2006540516@nixpkgs.nixlore.dev>
In-Reply-To: <391569.rc2006487787@nixpkgs.nixlore.dev>
References: <391569@nixpkgs.nixlore.dev> <391569.rc2006487787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391569#discussion_r2006540516
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/xz/xz-after-bootstrap.nix b/pkgs/tools/compression/xz/xz-after-bootstrap.nix
> @@ -0,0 +1,85 @@
> [...]
> +    ./autogen.sh
> +  '';
> +
> +  postPhases = [ "compareArtifacts" ];
> +
> +  compareArtifacts = ''
> +    diff $out/lib/liblzma.so ${xz.out}/lib/liblzma.so
> +  '';

There is also something that I experienced in my testing (again to keep things simple for this discussion I did not include it), is that sometimes packages have self references and we have to get rid of them before comparing the two versions.
