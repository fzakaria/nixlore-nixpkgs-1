From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescm: init at 1.8.2
Date: Sun, 18 Feb 2024 17:37:35 +0000
Message-ID: <284235.rc1493811987@nixpkgs.nixlore.dev>
In-Reply-To: <284235.rc1493400469@nixpkgs.nixlore.dev>
References: <284235@nixpkgs.nixlore.dev> <284235.rc1493400469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284235#discussion_r1493811987
X-GitHub-Login: toastal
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

I would recommend Nixpkgs be following whatever the upstream is doing since it’s less unexpected. There’s nothing wrong/weird about having a beta version folks can use/try either. If upstream removes `next` & stops all the docs saying `npm install -g purescm@next` then it would make sense to remove `purescm-next`. There’d also be nothing wrong IMO to moving 1.7 to stable for now too if it is more stable & continuing as is with next (or cutting a 2.0).
