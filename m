From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Fri, 09 May 2025 10:28:23 +0000
Message-ID: <395656.rc2081400798@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2076861163@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2076861163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2081400798
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  postInstall = ''
> +    rm $out/bin/betterctl
> +    chmod +x $out/share/better-control/better_control.py
> +    patchShebangs --build $out/bin
> +    substituteInPlace $out/bin/better-control \
> +      --replace-fail "python3" ""
> +    substituteInPlace $out/bin/control \
> +      --replace-fail "python3" ""

This is the error I get when I remove the `substituteInPlace`

```
./result/bin/better-control
  File "/nix/store/sy7jhji9hrph8ilcl22dhrkvwi1ifkw1-better-control-v6.11.4/share/better-control/better_control.py", line 1
    ELF
SyntaxError: source code cannot contain null bytes
```
