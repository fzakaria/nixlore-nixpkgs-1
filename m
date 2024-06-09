From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 20:52:16 +0000
Message-ID: <311811.rc1632390268@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632390268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdf2odt/package.nix b/pkgs/by-name/pd/pdf2odt/package.nix
> @@ -49,6 +49,10 @@ resholve.mkDerivation rec {
>        imagemagick
>        zip
>      ];
> +    execer = [
> +      # zip can exec; confirmed 2 invocations in pdf2odt don't
> +      "cannot:${zip}/bin/zip"

According to an [override in binlore](https://github.com/abathur/binlore/blob/a425d4a1d06ab8d952f49d61fea292ede53dd25c/overrides/zip-#L12) zip cannot exec. Should not this be done in zip itself?
