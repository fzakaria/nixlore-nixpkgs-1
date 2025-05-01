From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zenmap: init at 7.95
Date: Thu, 01 May 2025 07:12:34 +0000
Message-ID: <393262.rc2069924405@nixpkgs.nixlore.dev>
In-Reply-To: <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
References: <393262@nixpkgs.nixlore.dev> <393262.patch.61cfe16f4fe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393262#discussion_r2069924405
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenmap/package.nix b/pkgs/by-name/ze/zenmap/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  dependencies = with python3Packages; [
> +    pygobject3
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/zenmap" \
> +      --prefix PATH : ${lib.makeBinPath [ nmap ]}

```suggestion
  dontWrapGApps = true;

  preFixup = ''
    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ nmap ]})
  '';

  postInstall = ''
```
Otherwise you get this mess of wrappers :wink:  (Python + GApps + your PATH wrapper)
```
arne@nixOS> \ls -lah /nix/store/7sr0cnai7pwxcrnkxhppaw1x64iaasf9-zenmap-7.95/bin                                                                                                                                              ~/nixpkgs-wt-2
total 100K
dr-xr-xr-x 1 root root  266 1970-01-01 01:00 .
dr-xr-xr-x 1 root root   44 1970-01-01 01:00 ..
-r-xr-xr-x 1 root root  20K 1970-01-01 01:00 su-to-zenmap.sh
-r-xr-xr-x 1 root root 1,9K 1970-01-01 01:00 .su-to-zenmap.sh-wrapped
-r-xr-xr-x 1 root root  20K 1970-01-01 01:00 zenmap
-r-xr-xr-x 1 root root  20K 1970-01-01 01:00 .zenmap-wrapped
-r-xr-xr-x 1 root root  16K 1970-01-01 01:00 .zenmap-wrapped_
-r-xr-xr-x 1 root root  16K 1970-01-01 01:00 ..zenmap-wrapped-wrapped
-r-xr-xr-x 1 root root  780 1970-01-01 01:00 ...zenmap-wrapped-wrapped-wrapped
```
