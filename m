From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bullshit: init at 0-unstable-2018-05-28
Date: Wed, 24 Jan 2024 14:22:44 +0000
Message-ID: <282418.rc1464987639@nixpkgs.nixlore.dev>
In-Reply-To: <282418.rc1461126556@nixpkgs.nixlore.dev>
References: <282418@nixpkgs.nixlore.dev> <282418.rc1461126556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282418#discussion_r1464987639
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bullshit/package.nix b/pkgs/by-name/bu/bullshit/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  fixupPhase = ''
> +    runHook preFixup
> +    patchShebangs $out/bin/bullshit
> +    substituteInPlace $out/bin/bullshit \
> +        --replace /usr/lib/bullshit $out/share/wordlists/bullshit.txt \
> +        --replace awk '${gawk}/bin/awk'
> +    runHook postFixup
> +  '';

I do not think it was. But I don't get why you'd want to move it to the patch phase. All of these seem like fixups to me?
