From: "shard77" <shard77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzdb: init at 0-unstable-2020-02-26
Date: Sat, 10 Feb 2024 12:40:28 +0000
Message-ID: <283290.rc1485093934@nixpkgs.nixlore.dev>
In-Reply-To: <283290.rc1484902263@nixpkgs.nixlore.dev>
References: <283290@nixpkgs.nixlore.dev> <283290.rc1484902263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283290#discussion_r1485093934
X-GitHub-Login: shard77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fu/fuzzdb/package.nix b/pkgs/by-name/fu/fuzzdb/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "5656ab25dc6bb43bae32236fab775658a90d7380";
> +    hash = "sha256-7AORrXi443+VK5lbgcjqW4QS7asbXu/dCKj8uCMC0PY=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/wordlists/fuzzdb
> +    cp -a * $out/share/wordlists/fuzzdb

@h7x4 not sure about moving web backdoors, as this is supposed to be more of a mix of both.
Preferred would be to either have both wordlists and payloads from fuzzdb in the same directory, or to seperate them logically via `payloads` and `wordlists`.

For the docs, makes sense.

I'm hesitant about the structure, I'd say, we should keep them in `/share/` for now, the wordlist is pretty big and I think that dispatching different folders to either `wordlists` or `payloads` would take a significant amount of time and may not be useful if this isn't spread across other wordlists/payloads in nixpkgs. 

Let me know what you think about this - thanks.
