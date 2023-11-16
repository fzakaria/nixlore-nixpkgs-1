From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Thu, 16 Nov 2023 01:19:39 +0000
Message-ID: <267555.rc1395041723@nixpkgs.nixlore.dev>
In-Reply-To: <267555.rc1394756253@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.rc1394756253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1395041723
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,61 @@
> [...]
> -    chmod +x $out/bin/wordlists
> +  wordlistsBinaries = let
> +    wordlistsBin = writeShellScriptBin "wordlists" ''
> +      ${lib.getExe tree} ${wordlistsCollection}/share/wordlists
> +    '';
> +    wordlistsPathBin = writeShellScriptBin "wordlists_path" ''
> +      printf "${wordlistsCollection}/share/wordlists\n"
> +    '';

Yes, completely forgot! Thanks
