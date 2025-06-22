From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Sun, 22 Jun 2025 13:07:01 +0000
Message-ID: <402853.rc2160341487@nixpkgs.nixlore.dev>
In-Reply-To: <402853.rc2160337160@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev> <402853.rc2160337160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#discussion_r2160341487
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  rev = "c37f2a910173d8c9df42b40bd6efb583307a40cc";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.commit=${finalAttrs.rev}"

The downside is that this is used to generate a URL to the commit, appending this to `https://github.com/openhue/openhue-cli/commit/`, if I change it to version that won't work anymore. I haven't found a way to get the commit sha of the tag as a simple variable or even with a pre-existing function, but do you know if something like that exists?
