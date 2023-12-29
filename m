From: "ok-nick" <ok-nick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linearmouse: init at 0.9.5
Date: Fri, 29 Dec 2023 17:18:27 +0000
Message-ID: <277481.rc1438344057@nixpkgs.nixlore.dev>
In-Reply-To: <277481.rc1438301411@nixpkgs.nixlore.dev>
References: <277481@nixpkgs.nixlore.dev> <277481.rc1438301411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277481#discussion_r1438344057
X-GitHub-Login: ok-nick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/linearmouse/default.nix b/pkgs/os-specific/darwin/linearmouse/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    url = "https://github.com/linearmouse/linearmouse/releases/download/v${finalAttrs.version}/LinearMouse.dmg";
> +    hash = "sha256-T25H2CmDBt3J5zaC8gy87PyJONPsDZpF7S5eksRzgrA=";
> +  };
> +
> +  sourceRoot = "LinearMouse.app";
> +
> +  # https://discourse.nixos.org/t/help-with-error-only-hfs-file-systems-are-supported-on-ventura/25873
> +  unpackCmd = ''

`undmg` doesn't support unpacking APFS dmgs, so we use some of the macOS built-ins to do that for us. I'll leave a comment further explaining the issue.
