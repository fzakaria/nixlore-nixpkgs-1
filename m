From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau-beta: init at 0.1.564
Date: Sat, 19 Jul 2025 15:07:31 +0000
Message-ID: <425527.rc2217343278@nixpkgs.nixlore.dev>
In-Reply-To: <425527.rc2217338232@nixpkgs.nixlore.dev>
References: <425527@nixpkgs.nixlore.dev> <425527.rc2217338232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425527#discussion_r2217343278
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openutau-beta/package.nix b/pkgs/by-name/op/openutau-beta/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  runtimeDeps = [
> +    dbus
> +    portaudio
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +  postPatch = ''
> +    substituteInPlace OpenUtau/Program.cs --replace-quiet \

Admittedly, I think I chose the flag without intention. Come to think of it, `replace-fail` makes more sense... I will change that, thank you.
