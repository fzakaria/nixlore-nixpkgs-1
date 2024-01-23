From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumber: init at 2.5.2
Date: Tue, 23 Jan 2024 18:09:57 +0000
Message-ID: <274767.rc1463737373@nixpkgs.nixlore.dev>
In-Reply-To: <274767.rc1434992922@nixpkgs.nixlore.dev>
References: <274767@nixpkgs.nixlore.dev> <274767.rc1434992922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274767#discussion_r1463737373
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plumber/package.nix b/pkgs/by-name/pl/plumber/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  preCheck = ''
> +    export HOME="$(mktemp -d)"
> +  '';
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/streamdal/plumber/options.VERSION=${version}"

[go.mod](https://github.com/streamdal/plumber/blob/90ee8c815f6dec674dd51602332012d83827f4f5/go.mod#L1C1-L1C36) sets `module github.com/batchcorp/plumber` so need to use `-X github.com/batchcorp/plumber/options.VERSION=${version}`

https://github.com/streamdal/plumber/issues/363
