From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Thu, 02 May 2024 15:02:46 +0000
Message-ID: <308431.rc1587802075@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1587802075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    #mkdir -p $out/share/eyewitness
> +    cp -R * $out/share/eyewitness
> +    cp -R ${python311Packages.selenium}/lib/python3.11/site-packages/selenium $out/share/eyewitness/Python/modules
> +    sed -i "/from ssl import SSLError as sslerr/a \sys.path.insert(1, '$out/share/eyewitness/Python/modules')" $out/share/eyewitness/Python/modules/selenium_module.py
> +    bin=$out/bin/eyewitness
> +    cat > $bin << EOF
> +    #!/usr/bin/env sh
> +    exec python3.11 $out/share/eyewitness/Python/EyeWitness.py

```suggestion
    exec ${python3.interpreter} $out/share/eyewitness/Python/EyeWitness.py
```
