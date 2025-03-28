From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-tibber-exporter: init at 3.10.0
Date: Fri, 28 Mar 2025 08:28:06 +0000
Message-ID: <393912.rc2018136073@nixpkgs.nixlore.dev>
In-Reply-To: <393912.rc2018052919@nixpkgs.nixlore.dev>
References: <393912@nixpkgs.nixlore.dev> <393912.rc2018052919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393912#discussion_r2018136073
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix b/pkgs/by-name/pr/prometheus-tibber-exporter/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
> +    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.tag}"
> +    "-X github.com/prometheus/common/version.Branch=master"
> +    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
> +    "-X github.com/prometheus/common/version.BuildDate=1970-01-01T00:00:00Z" # needed for reproduceable binary

- fetchFromGithub has src.leaveDotGit
- whachyhacky solution but works (I`m not happy about that.)
- seeing all the other packages dancing around the similar issues 
- maybe fetchFromGithub could deliver some infrastructure support here
