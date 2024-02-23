From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdriverio: init at 8.32.2
Date: Fri, 23 Feb 2024 18:17:41 +0000
Message-ID: <290867.rc1501020608@nixpkgs.nixlore.dev>
In-Reply-To: <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
References: <290867@nixpkgs.nixlore.dev> <290867.patch.c9894ab176b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290867#discussion_r1501020608
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/webdriverio/package.nix b/pkgs/by-name/we/webdriverio/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    yq -i -o json '. + {"version":"${version}"}' package.json
> +  '';
> +
> +  postInstall = ''
> +    makeWrapper ${nodejs}/bin/node $out/bin/wdio \
> +      --add-flags $out/lib/node_modules/webdriverio-monorepo/node_modules/@wdio/cli/bin/wdio.js \
> +      ${lib.optionalString withFirefox "--prefix PATH : ${firefox}/bin"} \
> +      ${lib.optionalString withChromium "--prefix PATH : ${chromium}/bin"} \

What's the point of those options if it just takes the browser from PATH?
