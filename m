From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumber: init at 2.5.2
Date: Tue, 23 Jan 2024 17:22:37 +0000
Message-ID: <274767.rc1463666660@nixpkgs.nixlore.dev>
In-Reply-To: <274767.rc1434992922@nixpkgs.nixlore.dev>
References: <274767@nixpkgs.nixlore.dev> <274767.rc1434992922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274767#discussion_r1463666660
X-GitHub-Login: svrana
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

I took this from the upstream Makefile. It also does not work there and I'm not sure why, tried some alternatives, i.e, just options.VERSION but also didn't work, though seems to me both should work just fine. :(
