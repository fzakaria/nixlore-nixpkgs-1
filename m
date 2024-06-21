From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-mac: init at 2.24.11.85
Date: Fri, 21 Jun 2024 23:32:00 +0000
Message-ID: <321464.rc1649496452@nixpkgs.nixlore.dev>
In-Reply-To: <321464.patch.1bcac78aa963@nixpkgs.nixlore.dev>
References: <321464@nixpkgs.nixlore.dev> <321464.patch.1bcac78aa963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321464#discussion_r1649496452
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/whatsapp-for-mac/package.nix b/pkgs/by-name/wh/whatsapp-for-mac/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      curl
> +      xmlstarlet
> +      common-updater-scripts
> +    ];
> +    text = ''
> +      url=$(curl --silent "https://web.whatsapp.com/desktop/mac_native/updates/?branch=relbranch&configuration=Release")
> +      version=$(echo "$url" | xmlstarlet sel -t -v "substring-before(substring-after(//enclosure/@url, 'version='), '&')")
> +      update-source-version whatsapp "$version" --file=./pkgs/os-specific/darwin/whatsapp/default.nix

update this line with new path and package name
