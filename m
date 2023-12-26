From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ignite-cli: init at 28.1.0
Date: Tue, 26 Dec 2023 00:19:15 +0000
Message-ID: <276666.rc1436170945@nixpkgs.nixlore.dev>
In-Reply-To: <276666.rc1436153666@nixpkgs.nixlore.dev>
References: <276666@nixpkgs.nixlore.dev> <276666.rc1436153666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276666#discussion_r1436170945
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/ignite-cli/package.nix b/pkgs/by-name/ig/ignite-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  allowGoReference = true;
> +
> +  # Required for commands like `ignite version`, `ignite network` and others
> +  postFixup = ''
> +    wrapProgram $out/bin/ignite --prefix PATH : ${lib.makeBinPath [ go buf ]}
> +  '';
> +
> +  meta = with lib; {

fixed in https://github.com/NixOS/nixpkgs/pull/276666/commits/2f3dee3492801fffd9f56c6abf5cb20c31091808
