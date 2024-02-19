From: "f-f" <f-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Mon, 19 Feb 2024 08:18:30 +0000
Message-ID: <284235.rc1494158465@nixpkgs.nixlore.dev>
In-Reply-To: <284235.rc1493400469@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev> <284235.rc1493400469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#discussion_r1494158465
X-GitHub-Login: f-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/purescm/package.nix b/pkgs/by-name/pu/purescm/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +      mkdir -p $out/share/${pname}
> +      cp -r node_modules/ $out/share/${pname}
> +      mkdir -p $out/bin
> +      ln -s $out/share/${pname}/node_modules/.bin/purescm $out/bin
> +
> +    '';
> +
> +    passthru.tests = if lib.versionOlder "1.0.1" version then { } else {

Great! We have [just published 1.8.2](https://www.npmjs.com/package/purescm/v/1.8.2) on the `latest` line, and we'll stop using the `next` tag - I'd like to see it dropped from this PR as well
