From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: refactor
Date: Tue, 06 Feb 2024 00:35:51 +0000
Message-ID: <286380.rc1479089966@nixpkgs.nixlore.dev>
In-Reply-To: <286380.rc1477722745@nixpkgs.nixlore.dev>
References: <286380@nixpkgs.nixlore.dev> <286380.rc1477722745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286380#discussion_r1479089966
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -56,4 +69,4 @@ stdenv.mkDerivation (finalAttrs: {
>      platforms = platforms.all;
>      sourceProvenance = [ sourceTypes.binaryBytecode ];
>    };
> -})
> +}

finalAttrs should be used in place of `rec` wherever possible. It makes overriding more effective and in your case, allows you to remove the `let` binding that you made, see: https://nixos.org/manual/nixpkgs/stable/#mkderivation-recursive-attributes
