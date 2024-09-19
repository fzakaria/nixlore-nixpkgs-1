From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] ibus-engines.mozc-ut: init at 2.30.5544.102
Date: Thu, 19 Sep 2024 13:04:52 +0000
Message-ID: <314248.rc1766798642@nixpkgs.nixlore.dev>
In-Reply-To: <314248.rc1766701231@nixpkgs.nixlore.dev>
References: <314248@nixpkgs.nixlore.dev> <314248.rc1766701231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314248#discussion_r1766798642
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/merge-ut-dictionaries/package.nix b/pkgs/by-name/me/merge-ut-dictionaries/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +          --replace-fail "jawiki-latest-all-titles-in-ns0.gz" "${jawiki-all-titles-in-ns0}/jawiki-all-titles-in-ns0.gz"
> +
> +        substituteInPlace remove_duplicate_ut_entries.py \
> +          --replace-fail "url =" 'url = "${ibus-engines.mozc.src}/src/data/dictionary_oss/id.def"#' \
> +          --replace-fail "urllib.request.urlopen" "open" \
> +          --replace-fail "read().decode()" "read()"
> +
> +        for dir in ${builtins.toString dictionaries}; do

This is how I did it in my PR:

```nix
''
  for name in ${lib.escapeShellArgs dictionaries}; do
    ...
  done
''
```

This ensures that everything is escaped correctly.
