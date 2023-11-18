From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add package keymapp
Date: Sat, 18 Nov 2023 19:32:29 +0000
Message-ID: <268299.rc1398260499@nixpkgs.nixlore.dev>
In-Reply-To: <268299.patch.7cd1467a7737@nixpkgs.nixlore.dev>
References: <268299@nixpkgs.nixlore.dev> <268299.patch.7cd1467a7737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268299#discussion_r1398260499
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keymapp/default.nix b/pkgs/applications/misc/keymapp/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out/share/applications
> +      mkdir -p $out/opt
> +      mkdir -p $out/bin
> +
> +      install -m755 -D keymapp $out/opt/${pname}_bin
> +      substitute ${bashWrapper} $out/bin/${pname} --subst-var out

Couldn't we use an inline Desktop Item like here: https://github.com/Shawn8901/nix-configuration/blob/ae80dcb4c068c902fdbb7de1c8b76165c9aca599/packages/keymapp/default.nix#L7 
Then we possibly don't have to do the substitution thing (I personally don't like it, if it's preventable)

You could possibly also grab the keymapp.png from my package, so that we have a desktop item. I grabbed that from the AUR package.
