From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.15.0 -> 2.16.0
Date: Thu, 30 Jan 2025 09:43:21 +0000
Message-ID: <375309.rc1935303833@nixpkgs.nixlore.dev>
In-Reply-To: <375309.patch.e64988cb6685@nixpkgs.nixlore.dev>
References: <375309@nixpkgs.nixlore.dev> <375309.patch.e64988cb6685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375309#discussion_r1935303833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -51,6 +51,9 @@ stdenv.mkDerivation (finalAttrs: {
>    postPatch = ''
>      # Requires networking.
>      sed -i '/check_PROGRAMS += test-crbug1004254/d' test/Makefile.am
> +
> +    # Test causes error without patch shebangs.
> +    patchShebangs doc

Generally, we prefer specifying individual files when not too much trouble, since it forces us to review the scripts on updates. This is because sometimes a script requires host shebang, e.g. when test scripts is also used in installed tests. Now, this is pretty unlikely in `doc` directory but it is still a good idea IMO, for peace of mind.
