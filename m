From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Tail-tray
Date: Fri, 07 Feb 2025 12:51:29 +0000
Message-ID: <380047.rc1946480591@nixpkgs.nixlore.dev>
In-Reply-To: <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
References: <380047@nixpkgs.nixlore.dev> <380047.patch.dfd2eb6184e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380047#discussion_r1946480591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  extraBuildInputs = [
> +    davfs2
> +  ];
> +
> +  fixupPhase = ''
> +    substituteInPlace $out/share/applications/tail-tray.desktop --replace '/usr/local' $out
> +  '';

```suggestion
  postFixup = ''
    substituteInPlace $out/share/applications/tail-tray.desktop \
      --replace-fail '/usr/local' $out
  '';
```
