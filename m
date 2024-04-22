From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] license-go: init at 5.0.4
Date: Mon, 22 Apr 2024 20:09:39 +0000
Message-ID: <306090.rc1575304770@nixpkgs.nixlore.dev>
In-Reply-To: <306090@nixpkgs.nixlore.dev>
References: <306090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306090#discussion_r1575304770
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/license/package.nix b/pkgs/by-name/li/license/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  vendorHash = "sha256-kx3lPhmEo515sHgHBqDC6udz6xkZvB+nn6x3/JaBHbo=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${version}"
> +    "-X main.builtBy=nixpkgs"
> +    "-X main.commit=${src.rev}"

Remove `rec` too. (might be causing infinite recursion pretty sure its not)
```suggestion
    "-X main.commit=${version}"
```
