From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asfa: init at 0.10.0
Date: Mon, 17 Jun 2024 13:31:57 +0000
Message-ID: <316730.rc1642824648@nixpkgs.nixlore.dev>
In-Reply-To: <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
References: <316730@nixpkgs.nixlore.dev> <316730.patch.502b1ac291b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316730#discussion_r1642824648
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asfa/package.nix b/pkgs/by-name/as/asfa/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mkdir -p "$out/man/man1"
> +    help2man -o "$out/man/man1/asfa.1" "$out/bin/asfa"

Since you are creating manpages, do these things:

1.  Modify outputs:

   ```nix
      outputs = [ "out" "man" ];
   ```

2. create the manpages at `postBuild` instead of `postInstall` - yes, do not create them directly at the final output dir;
3. install them at `postInstall` via `installManpage *.1` (installManpage comes from `installShellFiles` package).
