From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freej2me: init at 0-unstable-2024-02-16
Date: Sun, 10 Nov 2024 12:42:26 +0000
Message-ID: <326677.rc1835685920@nixpkgs.nixlore.dev>
In-Reply-To: <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
References: <326677@nixpkgs.nixlore.dev> <326677.patch.fa05a68ae0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326677#discussion_r1835685920
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freej2me/package.nix b/pkgs/by-name/fr/freej2me/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    front-ends = [ "freej2me" "freej2me-lr" ];
> +    install-scripts = builtins.map mk-script-install front-ends;
> +  in ''
> +    runHook preInstall
> +
> +    install -D --mode=644 --verbose \
> +      build/freej2me{,-lr}.jar --target-directory=$out/share/java

`freej2me{,-lr}` is duplicated with the above `front-ends` list.
