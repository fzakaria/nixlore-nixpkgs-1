From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Resurrect ddclient
Date: Sun, 15 Oct 2023 21:56:20 +0000
Message-ID: <261241.rc1359956919@nixpkgs.nixlore.dev>
In-Reply-To: <261241.patch.6796985bbd6c@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev> <261241.patch.6796985bbd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241#discussion_r1359956919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  buildInputs = [ curl perl ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    # patch sheebang ddclient script which only exists after buildPhase
> +    preConfigure

Maybe worth to investigate if this could be made cleaner
