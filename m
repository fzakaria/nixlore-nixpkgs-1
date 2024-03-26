From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Tue, 26 Mar 2024 14:30:54 +0000
Message-ID: <299168.rc1539368948@nixpkgs.nixlore.dev>
In-Reply-To: <299168.patch.ccd2b1f74037@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.patch.ccd2b1f74037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r1539368948
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texpresso/default.nix b/pkgs/tools/typesetting/tex/texpresso/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      tectonic_version="$(curl -s "https://api.github.com/repos/let-def/texpresso/contents/tectonic" | jq -r '.sha')"
> +      nix-update --version=branch texpresso
> +      nix-update --version=branch=$tectonic_version texpresso.tectonic
> +    '';
> +  };
> +
> +  meta = {
> +    homepage = "https://github.com/let-def/texpresso";

```suggestion
    inherit (src.meta) homepage;
```
