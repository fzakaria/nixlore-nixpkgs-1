From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pint: init at 0.51.0
Date: Sat, 09 Dec 2023 11:12:27 +0000
Message-ID: <272939.rc1421402864@nixpkgs.nixlore.dev>
In-Reply-To: <272939.rc1421395219@nixpkgs.nixlore.dev>
References: <272939@nixpkgs.nixlore.dev> <272939.rc1421395219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272939#discussion_r1421402864
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  subPackages = [ "cmd/pint" ];
> +
> +  CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s"
> +    "-w"

I'm not sure why its very opinionated, I don't see a good reason to include the buildid. But you're right that this should be part of the Go builder. I'd say the same applies for -s -w.
