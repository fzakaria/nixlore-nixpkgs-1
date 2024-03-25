From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackit-cli: init at 0.1.0-prerelease.2
Date: Mon, 25 Mar 2024 09:01:49 +0000
Message-ID: <297245.rc1537242138@nixpkgs.nixlore.dev>
In-Reply-To: <297245.rc1536660769@nixpkgs.nixlore.dev>
References: <297245@nixpkgs.nixlore.dev> <297245.rc1536660769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297245#discussion_r1537242138
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackit-cli/package.nix b/pkgs/by-name/st/stackit-cli/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    #   --bash <($out/bin/stackit completion bash) \
> +    #   --zsh  <($out/bin/stackit completion zsh)  \
> +    #   --fish <($out/bin/stackit completion fish)
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/stackit \
> +      --prefix PATH : ${lib.makeBinPath [ less xdg-utils ]}

Is it fine that `less` is then also being suffixed?
