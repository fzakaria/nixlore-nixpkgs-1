From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.24.0 -> 1.25.0
Date: Tue, 08 Jul 2025 16:30:13 +0000
Message-ID: <423260.rc2192961320@nixpkgs.nixlore.dev>
In-Reply-To: <423260.rc2191578215@nixpkgs.nixlore.dev>
References: <423260@nixpkgs.nixlore.dev> <423260.rc2191578215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423260#discussion_r2192961320
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -28,31 +28,12 @@ buildGoModule (finalAttrs: {
> [...]
> -      --replace-fail "time.NewTimer(30 " "time.NewTimer(120 " \
> -      --replace-fail "time.NewTimer(time.Second * 10)" "time.NewTimer(time.Second * 120)" \
> -  '';
> -
>    ldflags = [
>      "-s"
>      "-w"
>      "-X github.com/VictoriaMetrics/VictoriaMetrics/lib/buildinfo.Version=${finalAttrs.version}"

> Imo we should leave it working with the "wrong" repo url and change it in the next release

The repo url is not wrong according upstream. 
If I understand the upstream issue correct all software from Victoria Metrics (organization) is importing the buildInfo from the victoriametrics repo, thus needing the VM repo as into in -X argument.
changing it results in not working versions n info.


As upstream did change the -X argument and not add a new buildInfo that seems to be at least intended rn.

I might be still wrong in what I understand from the written text in the issue/or, but it's at least how .

But let's see if/when upstream changes that.
