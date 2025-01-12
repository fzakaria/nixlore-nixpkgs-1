From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tldr: 1.6.1 -> 3.3.0; switch to tldr-python-client
Date: Sun, 12 Jan 2025 18:29:07 +0000
Message-ID: <372718.rc1912507618@nixpkgs.nixlore.dev>
In-Reply-To: <372718.patch.ffd55920e95f@nixpkgs.nixlore.dev>
References: <372718@nixpkgs.nixlore.dev> <372718.patch.ffd55920e95f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372718#discussion_r1912507618
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tldr/package.nix b/pkgs/by-name/tl/tldr/package.nix
> @@ -1,60 +1,67 @@
> [...]
> +    runHook preCheck
> +    pytest -k 'not test_error_message'
> +    runHook postCheck
> +  '';
> +
> +  doCheck = true;
>  
>    postInstall = ''

This should be conditional, see #308283
