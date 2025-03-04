From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hddfancontrol: 1.5.1->2.0.1
Date: Tue, 04 Mar 2025 17:51:41 +0000
Message-ID: <387029.rc1979941811@nixpkgs.nixlore.dev>
In-Reply-To: <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
References: <387029@nixpkgs.nixlore.dev> <387029.patch.aa8fe453981f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387029#discussion_r1979941811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hddfancontrol/package.nix b/pkgs/by-name/hd/hddfancontrol/package.nix
> @@ -1,45 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
>  
>    postInstall = ''
>      mkdir -p $out/etc/systemd/system
>      substitute systemd/hddfancontrol.service $out/etc/systemd/system/hddfancontrol.service \
> -        --replace /usr/bin/hddfancontrol $out/bin/hddfancontrol
> +        --replace-fail /usr/bin/hddfancontrol $out/bin/hddfancontrol

```suggestion
      --replace-fail /usr/bin/hddfancontrol $out/bin/hddfancontrol
```
