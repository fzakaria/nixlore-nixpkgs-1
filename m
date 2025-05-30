From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tfsort: init at 0.6.0
Date: Fri, 30 May 2025 14:55:13 +0000
Message-ID: <412346.rc2116083481@nixpkgs.nixlore.dev>
In-Reply-To: <412346.r2881509246@nixpkgs.nixlore.dev>
References: <412346@nixpkgs.nixlore.dev> <412346.r2881509246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412346#discussion_r2116083481
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tf/tfsort/package.nix b/pkgs/by-name/tf/tfsort/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-H3sdwIKJcOfExYKRafLaBMTyUArc7jTpoW5zynJLtAY=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=v${version}"
> +    "-X main.commit=${src.rev}"
> +    "-X main.date=2025-05-30"

I think these attriutes can be

```suggestion
    "-X main.commit=${version}"
    "-X main.date=1970-01-01"
```

like done here
https://github.com/NixOS/nixpkgs/blob/eee91a6ebad749c97037070a72335e5206a5cb46/pkgs/by-name/te/testkube/package.nix#L20-L23
