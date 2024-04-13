From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: Init at 2.0
Date: Sat, 13 Apr 2024 21:45:59 +0000
Message-ID: <303710.rc1564273019@nixpkgs.nixlore.dev>
In-Reply-To: <303710.rc1564267891@nixpkgs.nixlore.dev>
References: <303710@nixpkgs.nixlore.dev> <303710.rc1564267891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303710#discussion_r1564273019
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/4d/4d-minesweeper/package.nix b/pkgs/by-name/4d/4d-minesweeper/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +  dontStrip = true;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/gapophustu/4D-Minesweeper";
> +    description = "A 4D Minesweeper game written in Godot";
> +    license = licenses.mpl20;
> +    platforms   = platforms.linux;
> +    maintainers = with maintainers; [ nayala ];

```
❯ nix run github:NixOS/nixpkgs/pull/303710/head#4d-minesweeper
error: unable to execute '/nix/store/pwm564c2bv9y20j5qisvpgk3iwazrr52-4D-Minesweeper-2.0/bin/4D-Minesweeper': No such file or director
```
Needed by `nix run` and `getExe`, if `mainProgram` is not found, it looks for `./bin/${pname}`, however this behavior is deprecated.

https://github.com/NixOS/nixpkgs/blob/f4e4674ea5a981b2fcaa9139a58c49117baf28c5/lib/meta.nix#L167
