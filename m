From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beidconnect: init at 2.10
Date: Sun, 18 Aug 2024 20:57:22 +0000
Message-ID: <335607.rc1721055036@nixpkgs.nixlore.dev>
In-Reply-To: <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
References: <335607@nixpkgs.nixlore.dev> <335607.patch.3b4f6ef9686d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335607#discussion_r1721055036
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beidconnect/package.nix b/pkgs/by-name/be/beidconnect/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +  sourceRoot = "${finalAttrs.src.name}/linux";
> +
> +  postInstall = ''
> +    install -d $out/webkit-hosts $out/lib/mozilla/native-messaging-hosts
> +
> +    $out/bin/beidconnect -setup $out/bin $out/webkit-hosts $out/lib/mozilla/native-messaging-hosts
> +  '';

Regardless of the NixOS integration, these should go to the proper FHS paths as before rather than into `$out/webkit-hosts`. (BTW, Chromium doesn’t use WebKit any more and this format is specific to Chromium rather than the underlying Blink engine, so the path is pretty misleading anyway :) )
