From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kdeconnect-kde: hardcode sshfs path
Date: Mon, 13 May 2024 14:37:13 +0000
Message-ID: <311269.rc1598592923@nixpkgs.nixlore.dev>
In-Reply-To: <311269.rc1598515535@nixpkgs.nixlore.dev>
References: <311269@nixpkgs.nixlore.dev> <311269.rc1598515535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311269#discussion_r1598592923
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
> @@ -11,6 +14,19 @@
> [...]
> +      sshfs = lib.getExe sshfs;
> +    })
> +  ];
> +
> +  # Hardcoded as a QString, which is UTF-16 so Nix can't pick it up automatically
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +    echo "${sshfs}" > $out/nix-support/depends

That file isn't real and is not created by anything except us.
