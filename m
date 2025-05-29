From: "pacaroha" <pacaroha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-lambda-build: init at 2.1.0
Date: Thu, 29 May 2025 23:07:01 +0000
Message-ID: <412192.rc2114871982@nixpkgs.nixlore.dev>
In-Reply-To: <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
References: <412192@nixpkgs.nixlore.dev> <412192.patch.789fca0fa034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412192#discussion_r2114871982
X-GitHub-Login: pacaroha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-lambda-build.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    docker
> +  ];
> +
> +  propagatedNativeBuildInputs = [

I missed it when we started using `dependencies` instead of `propagatedNativeBuildInputs`, but I noticed that the switch solved some problems for me. (Namely, it made `poetry.withPlugins` work right so that `docker` shows up as a runtime dependency for Poetry when this plugin is enabled.)

Do you know anything about this change, and what `dependencies` now means? (It's okay if you don't want to take time to answer; I'm making the recommended change regardless.)
