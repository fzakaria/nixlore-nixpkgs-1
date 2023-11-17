From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Fri, 17 Nov 2023 00:18:33 +0000
Message-ID: <267461.rc1396525094@nixpkgs.nixlore.dev>
In-Reply-To: <267461@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1396525094
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/marcel/default.nix b/pkgs/shells/marcel/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, fetchFromGitHub
> +, python3
> +, bash
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "marcel";
> +  version = "0.17.0";

There has been a `v0.20.0` release yesterday, which fixed most of the hard-coded `/bin/bash` stuff, so that no longer needs patching.
Though, there hasn't been an actual GitHub release, only a tag. So until there's a release, you can use `rev="refs/tags/v${version}"` to fetch by tag.

(When changing versions, don't forget to change/delete the hash, else it will still use the previous version)
```suggestion
  version = "0.20.0";
```
