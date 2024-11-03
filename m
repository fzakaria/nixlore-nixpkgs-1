From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbconvert: init at 1.0.4
Date: Sun, 03 Nov 2024 21:18:25 +0000
Message-ID: <350741.rc1827068409@nixpkgs.nixlore.dev>
In-Reply-To: <350741.rc1827063837@nixpkgs.nixlore.dev>
References: <350741@nixpkgs.nixlore.dev> <350741.rc1827063837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350741#discussion_r1827068409
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbconvert/gui.nix b/pkgs/by-name/cb/cbconvert/gui.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postFixup = ''
> +    substituteInPlace $out/share/metainfo/cbconvert.metainfo.xml \
> +      --replace-fail "io.github.gen2brain.cbconvert" "cbconvert"
> +  '';
> +
> +  meta = cbconvert.meta // {
> +    mainProgram = "${pname}";

Good to know, thanks! I've done this.
