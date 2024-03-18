From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-desktop: init at 1.0.1
Date: Mon, 18 Mar 2024 15:34:03 +0000
Message-ID: <296127.rc1528789806@nixpkgs.nixlore.dev>
In-Reply-To: <296127.r1943438782@nixpkgs.nixlore.dev>
References: <296127@nixpkgs.nixlore.dev> <296127.r1943438782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296127#discussion_r1528789806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-mail/package.nix b/pkgs/by-name/pr/proton-mail/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +  unpackPhase = "dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner";

```suggestion
  unpackPhase = ''
    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
  '';
```
