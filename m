From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unhide-gui: init at 20220611
Date: Sat, 20 Jul 2024 11:53:33 +0000
Message-ID: <328578.rc1685403136@nixpkgs.nixlore.dev>
In-Reply-To: <328578@nixpkgs.nixlore.dev>
References: <328578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328578#discussion_r1685403136
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unhideGui/package.nix b/pkgs/by-name/un/unhideGui/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  buildInputs = [ unhide ];
> +
> +  postPatch = ''
> +    substituteInPlace unhideGui.py --replace-fail "\This" "This"
> +    substituteInPlace unhideGui.py --replace-fail "__credits__" "#__credits__"
> +    substituteInPlace unhideGui.py --replace-fail "./unhide-linux" "${unhide}/bin/unhide-linux"
> +    substituteInPlace unhideGui.py --replace-fail "./unhide-tcp" "${unhide}/bin/unhide-tcp"

```suggestion
    substituteInPlace unhideGui.py \
      --replace-fail "\This" "This" \
      --replace-fail "__credits__" "#__credits__" \
      --replace-fail "./unhide-linux" "${unhide}/bin/unhide-linux" \
      --replace-fail "./unhide-tcp" "${unhide}/bin/unhide-tcp"
```
