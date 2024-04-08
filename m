From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sbomnix: 1.4.5 -> 1.6.1
Date: Mon, 08 Apr 2024 11:21:43 +0000
Message-ID: <299429.rc1555655664@nixpkgs.nixlore.dev>
In-Reply-To: <299429.rc1553802123@nixpkgs.nixlore.dev>
References: <299429@nixpkgs.nixlore.dev> <299429.rc1553802123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299429#discussion_r1555655664
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbomnix/default.nix b/pkgs/tools/security/sbomnix/default.nix
> @@ -1,53 +1,85 @@
> [...]
> +
> +    wrapProgram $out/bin/nix_outdated \
> +        --prefix PATH : ${lib.makeBinPath [nix-visualize]}
> +
> +    wrapProgram $out/bin/provenance \
> +        --prefix PATH : ${lib.makeBinPath [nix]}
> +
> +  '';

Hnmh, I'd personally prefer keeping these separate. It makes it easier to split things up in the future, and you don't need to read the source anymore to figure out what's shelling out to what.
