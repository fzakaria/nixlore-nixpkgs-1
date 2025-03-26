From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbox: init at 1.3.7
Date: Wed, 26 Mar 2025 13:33:52 +0000
Message-ID: <383450.rc2014157971@nixpkgs.nixlore.dev>
In-Reply-To: <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
References: <383450@nixpkgs.nixlore.dev> <383450.patch.e8eec7ac439b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383450#discussion_r2014157971
X-GitHub-Login: drupol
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

Missing `meta.mainProgram`
