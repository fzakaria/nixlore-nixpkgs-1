From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-notify: init at 0-unstable-2024-03-19
Date: Tue, 02 Apr 2024 20:12:57 +0000
Message-ID: <299557.rc1548552427@nixpkgs.nixlore.dev>
In-Reply-To: <299557.rc1548337752@nixpkgs.nixlore.dev>
References: <299557@nixpkgs.nixlore.dev> <299557.rc1548337752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299557#discussion_r1548552427
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-notify/package.nix b/pkgs/by-name/gh/gh-notify/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  installPhase = ''
> +    install -D -m755 "gh-notify" "$out/bin/gh-notify"
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram "$out/bin/gh-notify" --prefix PATH : "${lib.makeBinPath [ fzf python3 ]}"

All the other already packaged `gh` extensions are Go modules which import the core `gh` module so they are working as standalone commands.

I think it would indeed be nice to package `gh-notify` as a standalone command for consistency. We should then also do the same for the recently packaged `gh-f`.
