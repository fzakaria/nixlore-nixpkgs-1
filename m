From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed: Fix runtime error with libgpg-error
Date: Sun, 20 Oct 2024 17:48:52 +0000
Message-ID: <349880.rc1807909579@nixpkgs.nixlore.dev>
In-Reply-To: <349880.patch.cfac9c18427c@nixpkgs.nixlore.dev>
References: <349880@nixpkgs.nixlore.dev> <349880.patch.cfac9c18427c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349880#discussion_r1807909579
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immersed/linux.nix b/pkgs/by-name/im/immersed/linux.nix
> @@ -2,8 +2,63 @@
> [...]
> +  src' = appimageTools.extract {
> +    inherit pname version;
> +    src = src;
> +
> +    postExtract = ''
> +      # Because of https://github.com/NixOS/nixpkgs/issues/267408
> +      cp ${libgpg-error}/lib/* $out/usr/lib/
> +    '';

```suggestion
    # Because of https://github.com/NixOS/nixpkgs/issues/267408
    postExtract = ''
      cp ${libgpg-error}/lib/* $out/usr/lib/
    '';
```
