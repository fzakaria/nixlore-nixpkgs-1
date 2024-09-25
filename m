From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: init at 0-unstable-2024-09-23
Date: Wed, 25 Sep 2024 19:47:07 +0000
Message-ID: <344234.rc1775909951@nixpkgs.nixlore.dev>
In-Reply-To: <344234.patch.ef49e8a7395c@nixpkgs.nixlore.dev>
References: <344234@nixpkgs.nixlore.dev> <344234.patch.ef49e8a7395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344234#discussion_r1775909951
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postFixup = ''
> +    makeWrapper ${nodejs}/bin/npx $out/bin/dokieli \
> +      --add-flags serve                            \
> +      --chdir $out/deps/dokieli
> +  '';

Running this in an empty environment, I can see that some executable are missing in the path (nodejs for example)
You can use this syntax to fix that:
`--prefix PATH : "${lib.makeBinPath [ A B C  ]}"`
