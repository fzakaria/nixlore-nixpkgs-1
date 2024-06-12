From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colorgrind: init at 0-unstable-2016-07-05
Date: Wed, 12 Jun 2024 08:27:50 +0000
Message-ID: <319261.rc1636041168@nixpkgs.nixlore.dev>
In-Reply-To: <319261.patch.b2009235f917@nixpkgs.nixlore.dev>
References: <319261@nixpkgs.nixlore.dev> <319261.patch.b2009235f917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319261#discussion_r1636041168
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colorgrind/package.nix b/pkgs/by-name/co/colorgrind/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    in
> +    ''
> +      install -Dm755 -t $out/bin colorgrind
> +      substituteInPlace $out/bin/colorgrind \
> +        --replace-fail "#!/usr/bin/perl" "#!${lib.getExe perl'}"
> +    '';
> +
> +  meta = {

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

meta.maintainers must be set for new packages.
