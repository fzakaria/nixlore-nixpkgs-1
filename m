From: "matrss" <matrss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Thu, 19 Oct 2023 19:48:03 +0000
Message-ID: <261867.rc1366034099@nixpkgs.nixlore.dev>
In-Reply-To: <261867.rc1365975736@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.rc1365975736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1366034099
X-GitHub-Login: matrss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -349,7 +364,6 @@ in
>          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
>        };
>        environment = env // {
> -        PATH = mkForce pkg.path;

Ah, I think I found where .path is coming from: https://github.com/NixOS/nixpkgs/blob/ca012a02bf8327be9e488546faecae5e05d7d749/nixos/lib/systemd-lib.nix#L320-L334

That would mean it adds e.g. coreutils in addition to whats set in there.

I am not sure though if `path = [ pkg ]` is equivalent to what I removed, since `pkg.path` seems to contain what paperless-ngx depends on:
```
nix-repl> flake.outputs.legacyPackages.x86_64-linux.paperless-ngx.path 
"/nix/store/8if1863vzykmkq2wjww3xh13nay6gv8w-ghostscript-with-X-10.01.2/bin:/nix/store/kz6npf63ilshjmdn57bhc6wib45k4q0l-imagemagick-7.1.1-19/bin:/nix/store/hhixqhl795jjk7ffxphcr56c2jh2jq38-jbig2enc-0.29/bin:/nix/store/if7q6k2a8dxywl5dllh9qb3fl8advrdb-optipng-0.7.7/bin:/nix/store/4m1043wj0q5akpqd5zd16px9rwcv9x4h-pngquant-2.17.0/bin:/nix/store/46p3xi0bcbl6gdxwjv8cz7biwzzmyipq-qpdf-11.6.1/bin:/nix/store/6mcqj8fbagnr154aw9h7rcf2cihpq04j-tesseract-5.3.2/bin:/nix/store/ksk8l99rqd67qrrpp2gk1sizyf4523ij-unpaper-7.0.0/bin:/nix/store/2n076g3dlhgcz8xhlzzdgcfxcw9ylaqf-poppler-utils-23.08.0/bin"
```
So that PATH line was not adding paperless itself to the path...
