From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Thu, 16 Nov 2023 01:19:26 +0000
Message-ID: <267555.rc1395041633@nixpkgs.nixlore.dev>
In-Reply-To: <267555.rc1394734983@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.rc1394734983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1395041633
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,61 @@
> [...]
> +        "$out"
> +      ] [
> +        (map (p: ''-path "${p}"''))
> +        (builtins.concatStringsSep " -o ")
> +      ];
> +    in ''
> +      find $out -type d ! \( ${pathsToKeep} \) -printf "rm -r \"%p\" 2>/dev/null || true\n" | sh
> +    '';

Yeah, I'm not a fan of it either.

I played around with it for a long time. I found that if I keep the current arguments but only match `"$out/share/wordlists/*"`, it will go ahead and delete `$out`, `$out/share`, and `$out/share/wordlists`. And it will also do so in the order specified, meaning the two last commands end up failing, which is why the `|| true` is there. Now `-exec` isn't available anymore, because `|| true` would be parsed as part of `find` ... and so on.

If you're able to come up with anything shorter, I'll happily replace this!
