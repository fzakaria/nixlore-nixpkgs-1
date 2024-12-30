From: "damidoug" <damidoug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_spotube:_3.8.3_=E2=86=92_3.9.0_|_add_aarch64-li?= =?utf-8?q?nux_support.?=
Date: Mon, 30 Dec 2024 18:44:42 +0000
Message-ID: <368631.rc1899729418@nixpkgs.nixlore.dev>
In-Reply-To: <368631.rc1899636461@nixpkgs.nixlore.dev>
References: <368631@nixpkgs.nixlore.dev> <368631.rc1899636461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368631#discussion_r1899729418
X-GitHub-Login: damidoug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -1,63 +1,63 @@
> [...]
> +        "x86_64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };
> +        "aarch64-darwin" = fetchArtifact {
> +          filename = "Spotube-macos-universal.dmg";
> +          hash = "sha256-wwIIKY+bmMJZigc2AK/QMg142uvZ+D6LOddzedJM5f8=";
> +        };

```
[nix-shell:~/Downloads/nixpkgs]$ nix-build -A spotube.sources
these 2 derivations will be built:
  /nix/store/j4p94j0n8z6gj3wd17nk4fjf4i52hq3j-Spotube-linux-x86_64.deb.drv
  /nix/store/l24nksf52jb9m1fmffqfylhn061dk9lg-Spotube-linux-aarch64.deb.drv
building '/nix/store/l24nksf52jb9m1fmffqfylhn061dk9lg-Spotube-linux-aarch64.deb.drv'...
building '/nix/store/j4p94j0n8z6gj3wd17nk4fjf4i52hq3j-Spotube-linux-x86_64.deb.drv'...

trying https://github.com/KRTirtho/spotube/releases/download/v3.9.0/Spotube-linux-aarch64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://github.com/KRTirtho/spotube/releases/download/v3.9.0/Spotube-linux-x86_64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 18.9M  100 18.9M    0     0  12.4M      0  0:00:01  0:00:01 --:--:-- 30.9M
100 19.2M  100 19.2M    0     0  10.6M      0  0:00:01  0:00:01 --:--:-- 20.8M
/nix/store/h4cacazy1imwddy70khln5gah2kljzlz-Spotube-macos-universal.dmg
/nix/store/9sk5igi898aiz6jzx9585yc445a8rfys-Spotube-linux-aarch64.deb
/nix/store/h4cacazy1imwddy70khln5gah2kljzlz-Spotube-macos-universal.dmg
/nix/store/wgsnv01ixhq0yl05zj1722f28v60y0d8-Spotube-linux-x86_64.deb
```

cool? sorry for asking but I never had use passthru.
