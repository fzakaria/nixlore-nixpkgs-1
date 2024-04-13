From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: Init at 2.0
Date: Sat, 13 Apr 2024 22:46:21 +0000
Message-ID: <303710.rc1564298083@nixpkgs.nixlore.dev>
In-Reply-To: <303710.rc1564267891@nixpkgs.nixlore.dev>
References: <303710@nixpkgs.nixlore.dev> <303710.rc1564267891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303710#discussion_r1564298083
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

`nix run` is a shell command, it runs the *main executable* of a package.

`lib.getExe` is a Nix language function, an example usage would be
```nix
{
  programs.foo.package = lib.getExe pkgs.bar;
}
```
which is basically
```nix
{
  programs.foo.package = /nix/store/xxxxx-bar-0.1.0/bin/<insert `mainProgram` here>;
}
```
Both `getExe` and `nix run` needs to know the main executable of the package, which is not always the same to the package's pname.
