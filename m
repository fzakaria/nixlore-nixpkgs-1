From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mqtt-explorer: init at 0.4.0-beta.6
Date: Tue, 16 Jul 2024 19:52:32 +0000
Message-ID: <323143.rc1679992646@nixpkgs.nixlore.dev>
In-Reply-To: <323143.rc1679785540@nixpkgs.nixlore.dev>
References: <323143@nixpkgs.nixlore.dev> <323143.rc1679785540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323143#discussion_r1679992646
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/MQTT-Explorer/package.nix b/pkgs/by-name/mq/MQTT-Explorer/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +in
> +# NOTE MQTT-Explorer has 3 yarn subpackages and uses relative links
> +# between them, which makes it hard to package them via 3 `mkYarnPackage`
> +# since the resulting `node_modules` directories don't have the same structure
> +# as if they were installed directly. Hence why we opted to use a
> +# `stdenv.mkDerivation` instead.
> +stdenv.mkDerivation rec {
> +  pname = "MQTT-Explorer";

Should I `s/MQTT-Explorer/mqtt-explorer/g`? The official full name of the app is `MQTT-Explorer` so I am not really entirely sure about this... or just the `pname`?
