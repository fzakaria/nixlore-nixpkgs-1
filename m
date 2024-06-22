From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skkDictionaries: split up skk-dicts
Date: Sat, 22 Jun 2024 18:26:22 +0000
Message-ID: <266144.rc1649761439@nixpkgs.nixlore.dev>
In-Reply-To: <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
References: <266144@nixpkgs.nixlore.dev> <266144.patch.7720f1a3f39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266144#discussion_r1649761439
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/skk/skk-dicts/default.nix b/pkgs/tools/inputmethods/skk/skk-dicts/default.nix
> @@ -1,77 +1,202 @@
> [...]
> -      $out/share/$(dictname ${assoc}) >> $dst
> -  '';
> +        doInstallCheck = true;
> +        installCheckPhase = ''
> +          emptydict=': 0 candidates$'
> +          ${skktools}/bin/skkdic-count /dev/null | grep "$emptydict"
> +          ${skktools}/bin/skkdic-count $out/share/skk/* | grep -v "$emptydict"
> +        '';

I added a new test to see if there are any actual entries in the dictionary files.
