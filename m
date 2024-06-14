From: "repomaa" <repomaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ksoloti: init at 1.0.12-8
Date: Fri, 14 Jun 2024 08:39:39 +0000
Message-ID: <319591.rc1639485056@nixpkgs.nixlore.dev>
In-Reply-To: <319591.rc1638399393@nixpkgs.nixlore.dev>
References: <319591@nixpkgs.nixlore.dev> <319591.rc1638399393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319591#discussion_r1639485056
X-GitHub-Login: repomaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ks/ksoloti/package.nix b/pkgs/by-name/ks/ksoloti/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +    wrapProgram "$out/opt/ksoloti/Ksoloti.sh" \
> +      --prefix PATH : '${lib.makeBinPath [ zulu gcc-arm-embedded-6 ]}' \
> +      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ gcc-arm-embedded-6 ]}' \
> +      --set JAVA_HOME '${zulu}' \
> +      --set axoloti_release $out/opt/ksoloti \
> +      --set axoloti_home AXOLOTI_HOME
> +
> +    substituteInPlace $out/opt/ksoloti/Ksoloti.sh --replace "'AXOLOTI_HOME'" '"$XDG_DATA_HOME/ksoloti"'

I added a fallback. :+1:
