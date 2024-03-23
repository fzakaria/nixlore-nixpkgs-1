From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opcua-commander: init at 0.37.0
Date: Sat, 23 Mar 2024 12:16:29 +0000
Message-ID: <298088.rc1536623985@nixpkgs.nixlore.dev>
In-Reply-To: <298088.rc1536619887@nixpkgs.nixlore.dev>
References: <298088@nixpkgs.nixlore.dev> <298088.rc1536619887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298088#discussion_r1536623985
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace package.json \
> +      --replace-warn "npx -y esbuild" "esbuild"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/opcua-commander \
> +      --prefix PATH : "${lib.makeBinPath [nodejs]}"
> +  '';

I've added a comment with instructions to run the app against the demo server of the organization that created the utility. That should be available for anyone, no need to setup your own server for testing.
