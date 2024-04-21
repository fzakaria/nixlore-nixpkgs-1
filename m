From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teamspeak_client: add ts3Plugins support, ts3-crosstalk: init at 1.6.3.111601-unstable-2024-04-22
Date: Sun, 21 Apr 2024 22:14:03 +0000
Message-ID: <305852.rc1573935416@nixpkgs.nixlore.dev>
In-Reply-To: <305852.patch.eff542ee6fbf@nixpkgs.nixlore.dev>
References: <305852@nixpkgs.nixlore.dev> <305852.patch.eff542ee6fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305852#discussion_r1573935416
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/teamspeak-pluginsdk/package.nix b/pkgs/by-name/te/teamspeak-pluginsdk/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  outputs = [ "dev" "test_plugin" "out" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $dev $out

This leaves out as an empty dir which isn't great but you must have an out unfortunately. I tried symlinking out to dev but that results in a cycle as dev refers to out as a propagatedBuildInput.

I'll squash the init of this later.
