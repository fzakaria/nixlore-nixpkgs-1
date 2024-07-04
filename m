From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-release-cli: init at 0.18.0
Date: Thu, 04 Jul 2024 16:18:09 +0000
Message-ID: <323147.rc1665893985@nixpkgs.nixlore.dev>
In-Reply-To: <323147.rc1665112016@nixpkgs.nixlore.dev>
References: <323147@nixpkgs.nixlore.dev> <323147.rc1665112016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323147#discussion_r1665893985
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitlab-release-cli/package.nix b/pkgs/by-name/gi/gitlab-release-cli/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "release-cli";
> +    rev = "v${version}";
> +    sha256 = "sha256-CCSice/uMf2OfFNEpwwhX6A0wrSsC1v9XWEhAAwQRso=";
> +  };
> +
> +  vendorHash = "sha256-UwDMRsWbk8rEv2d5FssIzCLby68YZULoxd3/JGLsCQU=";
> +
> +  meta = with lib; {

`lib` is a very broad scope, which when mixed with the [inherit issues](https://nix.dev/guides/best-practices#with-scopes) of `with ...;` can lead to a confusion at best and weird variable shadowing at worst. also see https://github.com/NixOS/nixpkgs/issues/208242
