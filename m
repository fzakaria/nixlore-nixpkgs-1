From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpig: init at 1.6
Date: Wed, 03 Apr 2024 16:53:06 +0000
Message-ID: <300555.rc1550110722@nixpkgs.nixlore.dev>
In-Reply-To: <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
References: <300555@nixpkgs.nixlore.dev> <300555.patch.7583ec12b017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300555#discussion_r1550110722
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dh/dhcpig/package.nix b/pkgs/by-name/dh/dhcpig/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  dependencies = with python3.pkgs; [
> +    scapy
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pig.py $out/bin/dhcpig

```suggestion
    install -Dm755 pig.py $out/bin/dhcpig
```

The `mkdir -p $out/bin` is not needed now
