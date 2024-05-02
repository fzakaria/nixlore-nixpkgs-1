From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Thu, 02 May 2024 20:13:50 +0000
Message-ID: <308431.rc1588297997@nixpkgs.nixlore.dev>
In-Reply-To: <308431.rc1587801648@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.rc1587801648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1588297997
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    cp -R * $out/share/eyewitness
> +    cp -R ${python311Packages.selenium}/lib/python3.11/site-packages/selenium $out/share/eyewitness/Python/modules
> +    sed -i "/from ssl import SSLError as sslerr/a \sys.path.insert(1, '$out/share/eyewitness/Python/modules')" $out/share/eyewitness/Python/modules/selenium_module.py
> +    bin=$out/bin/eyewitness
> +    cat > $bin << EOF
> +    #!/usr/bin/env sh
> +    exec python3.11 $out/share/eyewitness/Python/EyeWitness.py
> +    EOF

All problems solved, can you check for any more adjustments?
