From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 16:02:46 +0000
Message-ID: <383450.rc2014513663@nixpkgs.nixlore.dev>
In-Reply-To: <383450.rc2014157971@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.rc2014157971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014513663
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/buildbox-run-bubblewrap --prefix PATH : ${lib.makeBinPath [ bubblewrap ]}
> +    ln -sf buildbox-run-bubblewrap $out/bin/buildbox-run
> +  '';
> +
> +  meta = {

It’s not necessary to set if there’s no sensible choice for `lib.getExe buildbox` or `nix run nixpkgs#buildbox` to use.
