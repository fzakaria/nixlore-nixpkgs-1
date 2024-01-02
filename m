From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: 1.8.3 -> 1.9.0
Date: Tue, 02 Jan 2024 14:39:34 +0000
Message-ID: <278255.rc1439509075@nixpkgs.nixlore.dev>
In-Reply-To: <278255.patch.233d66da7fbf@nixpkgs.nixlore.dev>
References: <278255@nixpkgs.nixlore.dev> <278255.patch.233d66da7fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278255#discussion_r1439509075
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rbw/default.nix b/pkgs/tools/security/rbw/default.nix
> @@ -49,6 +51,7 @@ rustPlatform.buildRustPackage rec {
>  
>    postInstall = ''
>      install -Dm755 -t $out/bin bin/git-credential-rbw
> +    patchShebangs $out/bin/git-credential-rbw

I believe this is not needed, since `patchShebangsAuto` adds it by default
```suggestion
```
