From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seclists: init at 2023.3
Date: Mon, 16 Oct 2023 06:37:29 +0000
Message-ID: <261322.rc1360178837@nixpkgs.nixlore.dev>
In-Reply-To: <261322.patch.c17509a14238@nixpkgs.nixlore.dev>
References: <261322@nixpkgs.nixlore.dev> <261322.patch.c17509a14238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261322#discussion_r1360178837
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/seclists/default.nix b/pkgs/tools/security/seclists/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "seclists";
> +    rev = "upstream/${version}";
> +    hash = "sha256-mJgCzp8iKzSWf4Tud5xDpnuY4aNJmnEo/hTcuGTaOWM=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp -r * $out/bin

The output should not go to `bin` from my point of view. Some tools are already using `wordlists`. E. g., 

```nix
  outputs = [
    "wordlists"
  ];

  postInstall = ''
    mkdir -p $wordlists
    cp -R * $wordlists
  '';
```

It would probably be required to adjust the directory names as directories with names that start with an upper case letter are a bit uncommon and will make it hard to navigate as user wouldn't except it. At the other hand if one comes from the repo then the names match.
