From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: init at 8293_stable
Date: Sun, 06 Oct 2024 09:34:20 +0000
Message-ID: <324183.rc1788995645@nixpkgs.nixlore.dev>
In-Reply-To: <324183.rc1784866932@nixpkgs.nixlore.dev>
References: <324183@nixpkgs.nixlore.dev> <324183.rc1784866932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324183#discussion_r1788995645
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/avdump3 $out/bin
> +    mv * $out/share/avdump3
> +    cat > $out/bin/avdump3 <<EOF
> +    #!/bin/sh

I'm not sure what exactly you're suggesting, but would it be acceptable to simply replace `#!/bin/sh` with `#!${runtimeShell}` in this inline script? That seems the simplest, and it's a pattern that occurs elsewhere in nixpkgs.
