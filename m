From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caesura: init at 0.25.2
Date: Mon, 16 Jun 2025 10:25:18 +0000
Message-ID: <417031.rc2149603986@nixpkgs.nixlore.dev>
In-Reply-To: <417031.rc2148995995@nixpkgs.nixlore.dev>
References: <417031@nixpkgs.nixlore.dev> <417031.rc2148995995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417031#discussion_r2149603986
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/caesura/package.nix b/pkgs/by-name/ca/caesura/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +    source: $(mktemp -d)
> +    verbosity: trace
> +    EOF
> +  '';
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/caesura \
> +      --suffix PATH : ${lib.makeBinPath runtimeDeps}

Yeah, I see downsides to both. I always default to `suffix` to favor picking up the user's software (e.g: a customized `mpv`). In this specific case, that's probably not necessary/useful.

Will apply the suggestion.
