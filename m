From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 13:30:23 +0000
Message-ID: <400439.rc2052387802@nixpkgs.nixlore.dev>
In-Reply-To: <400439.rc2051964022@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.rc2051964022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052387802
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -7,27 +7,28 @@
> [...]
> -  ldFlags = [
> +  ldflags = [
>      "-s"
>      "-w"
> +    "-X main.Version=${version}"
> +  ];
> +
> +  patches = [

good point - updated the PR to remove this patch. This way there's no patch or `substituteInPlace` for the version string. It looks like the updates were failing because upstream changed the version string which meant that the call to `substituteInPlace` was failing. Not having any version string to find/replace is the most robust way to approach this, I think.
