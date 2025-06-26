From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ioq3-shareware: init
Date: Thu, 26 Jun 2025 07:51:26 +0000
Message-ID: <417792.rc2168429502@nixpkgs.nixlore.dev>
In-Reply-To: <417792.rc2160243977@nixpkgs.nixlore.dev>
References: <417792@nixpkgs.nixlore.dev> <417792.rc2160243977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417792#discussion_r2168429502
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/ioq3-shareware/package.nix b/pkgs/by-name/io/ioq3-shareware/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  assets = runCommand "ioq3-assets" { } ''
> +    mkdir -p $out/share/ioquake3
> +    tail +356 ${apoint} | tar -zx baseq3
> +    tail +165 ${demo} | tar -zx -C baseq3 --strip-components=1 demoq3/pak0.pk3
> +    mv baseq3 $out/share/ioquake3/baseq3
> +  '';
> +in
> +ioquake3.overrideAttrs (old: {

I'd prefer to see it in its final form.  I don't get the impression there's any urgency here?
