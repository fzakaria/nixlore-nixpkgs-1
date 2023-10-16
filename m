From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Resurrect ddclient
Date: Mon, 16 Oct 2023 19:27:08 +0000
Message-ID: <261241.rc1361176184@nixpkgs.nixlore.dev>
In-Reply-To: <261241.rc1359956919@nixpkgs.nixlore.dev>
References: <261241@nixpkgs.nixlore.dev> <261241.rc1359956919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261241#discussion_r1361176184
X-GitHub-Login: bjornfor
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

It isn't needed anymore, perhaps because the perl deps were replaced with curl.
