From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Sun, 21 Jan 2024 23:53:36 +0000
Message-ID: <278526.rc1461221015@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1441156792@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1441156792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1461221015
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/overseerr/default.nix b/pkgs/servers/overseerr/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +    makeWrapper '${nodejs}/bin/node' "$out/bin/overseerr" \
> +      --add-flags "$out/libexec/overseerr/deps/overseerr/dist/index.js" \
> +      --set NODE_ENV production
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    (

I'm not sure whether you're asking if manually disabling `dotglob` would be problematic, or whether leaving it on would.

I don't think manually disabling it is a problem, but opening a subshell seems to me like a cleaner solution since it guarantees any state changes gets reverted at the end.

As for whether leaving `dotglob` on is a problem, I don't think anyone would ever realistically be affected by this one instance. But being able to assume default shell settings when you override any phase for any package is a nice quality to provide.
