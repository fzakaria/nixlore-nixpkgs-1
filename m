From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcd: init at 0.15.2
Date: Sun, 27 Apr 2025 17:07:03 +0000
Message-ID: <402071.rc2062679002@nixpkgs.nixlore.dev>
In-Reply-To: <402071.rc2062224576@nixpkgs.nixlore.dev>
References: <402071@nixpkgs.nixlore.dev> <402071.rc2062224576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402071#discussion_r2062679002
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dcd/package.nix b/pkgs/by-name/dc/dcd/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 bin/dcd-{client,server} -t "$out/bin"

Because this way bash variable expansion will consider it one string even if $out contained a space character.
In nixpkgs, this almost never happens,
 but I would still like to get into the habit of writing safe bash code.
