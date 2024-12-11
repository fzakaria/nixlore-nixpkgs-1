From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kasmvnc: init at 1.3.3
Date: Wed, 11 Dec 2024 11:55:52 +0000
Message-ID: <363943.rc1880061493@nixpkgs.nixlore.dev>
In-Reply-To: <363943.rc1879148331@nixpkgs.nixlore.dev>
References: <363943@nixpkgs.nixlore.dev> <363943.rc1879148331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363943#discussion_r1880061493
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasmvnc-xvnc/package.nix b/pkgs/by-name/ka/kasmvnc-xvnc/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +  ];
> +
> +  xorgSource = xorgserver.src;
> +
> +  patchPhase = ''
> +    mkdir -p unix/xserver
> +    cp -R ${src}/unix/xserver unix/
> +    tar -xf ${xorgSource} -C unix/xserver --strip-components=1

That for some reason does not want to work.
```
Running phase: unpackPhase
unpacking source archive /nix/store/bfql04izq403z8khs3xwlwlwmrdgcrf9-source
source root is source
tar: unix/xserver: Cannot open: No such file or directory
tar: Error is not recoverable: exiting now
```

```
  postUnpack = ''
    cp -R ${src}/unix/xserver unix/
    tar -xf ${xorgSource} -C unix/xserver --strip-components=1
  '';

```
