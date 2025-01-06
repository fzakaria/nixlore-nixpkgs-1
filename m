From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_notify-osd:_0.9.34_=E2=86=92_0.9.35+20.04.20191?= =?utf-8?q?129?=
Date: Mon, 06 Jan 2025 08:02:13 +0000
Message-ID: <369308.rc1903798861@nixpkgs.nixlore.dev>
In-Reply-To: <369308.patch.5f7c8194f5b4@nixpkgs.nixlore.dev>
References: <369308@nixpkgs.nixlore.dev> <369308.patch.5f7c8194f5b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369308#discussion_r1903798861
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notify-osd/package.nix b/pkgs/by-name/no/notify-osd/package.nix
> @@ -1,50 +1,72 @@
> [...]
> +
> +  configureFlags = [
> +    ''--libexecdir=$(out)/bin''
> +  ];
>  
>    preFixup = ''
> -    wrapProgram "$out/bin/notify-osd" \
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \

I think that it's better not to couple this with `meta.mainProgram`.
I would leave the hardcoded version here.
