From: "Rishabh5321" <Rishabh5321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] better-control: init at 6.11.6
Date: Sat, 10 May 2025 05:21:34 +0000
Message-ID: <395656.rc2082846809@nixpkgs.nixlore.dev>
In-Reply-To: <395656.rc2082719029@nixpkgs.nixlore.dev>
References: <395656@nixpkgs.nixlore.dev> <395656.rc2082719029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395656#discussion_r2082846809
X-GitHub-Login: Rishabh5321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/better-control/package.nix b/pkgs/by-name/be/better-control/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  dontWrapGApps = true;
> +
> +  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
> +
> +  postInstall = ''
> +    rm $out/bin/betterctl
> +    chmod +x $out/share/better-control/better_control.py
> +    patchShebangs --build $out/bin

Yeah this is just for launching the script and I think this should be fine instead of using patchShebangs.
```
    substituteInPlace $out/bin/* \
      --replace-fail "/bin/bash" "/usr/bin/env bash" \
      --replace-fail "python3 " ""
```
