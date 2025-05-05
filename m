From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Mon, 05 May 2025 13:59:38 +0000
Message-ID: <395656.rc2073506732@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2073000490@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2073000490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2073506732
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    substituteInPlace $out/bin/better-control \
> +      --replace-fail "/bin/bash" "/usr/bin/env bash" \
> +      --replace-fail "python3 " ""
> +    substituteInPlace $out/bin/control \
> +      --replace-fail "/bin/bash" "/usr/bin/env bash" \
> +      --replace-fail "python3 " ""
> +    substituteInPlace $out/share/applications/better-control.desktop \
> +      --replace-fail "/usr/bin/" ""

I tried but it seems like I am over complicating as I still need to substitute python.


```
  postInstall = ''
    rm $out/bin/betterctl
    chmod +x $out/share/better-control/better_control.py
    patchShebangs --build $out/bin/better-control
    patchShebangs --build $out/bin/control
    substituteInPlace $out/bin/better-control \
      --replace-fail "python3 " ""
    substituteInPlace $out/bin/control \
      --replace-fail "python3 " ""
    substituteInPlace $out/share/applications/better-control.desktop \
      --replace-fail "/usr/bin/" ""
  '';

```

And without it application throws error

```
  File "/nix/store/c83mgaf1i5ngaazhp729fbfrgzl504bz-better-control-v6.11.4/share/better-control/better_control.py", line 1
    ELF
SyntaxError: source code cannot contain null bytes
```
