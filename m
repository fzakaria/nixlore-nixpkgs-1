From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plumber: init at 2.5.2
Date: Fri, 22 Dec 2023 11:51:21 +0000
Message-ID: <274767.rc1434992922@nixpkgs.nixlore.dev>
In-Reply-To: <274767.patch.a7a2a75f279f@nixpkgs.nixlore.dev>
References: <274767@nixpkgs.nixlore.dev> <274767.patch.a7a2a75f279f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274767#discussion_r1434992922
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

should this set the version somehow? it doesn't seem to appear when using the command line.
```console
$ ./result/bin/plumber --version
UNSET
```
