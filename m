From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snmpwn: init at 0.97b
Date: Sun, 05 Nov 2023 16:35:12 +0000
Message-ID: <265630.rc1382606631@nixpkgs.nixlore.dev>
In-Reply-To: <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
References: <265630@nixpkgs.nixlore.dev> <265630.patch.0ef601653342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265630#discussion_r1382606631
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snmpwn/package.nix b/pkgs/by-name/sn/snmpwn/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildInputs = [ rubyEnv.wrappedRuby ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp *.rb $out/bin
> +    mv $out/bin/snmpwn.rb $out/bin/snmpwn
> +  '';

```suggestion
  installPhase = ''
    runHook preBuild
    mkdir -p $out/bin
    cp *.rb $out/bin
    mv $out/bin/snmpwn.rb $out/bin/snmpwn
    runHook postBuild
  '';
```
