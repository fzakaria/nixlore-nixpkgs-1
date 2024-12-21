From: "kraanzu" <kraanzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dooit-extras: init at 0.2.0
Date: Sat, 21 Dec 2024 15:33:45 +0000
Message-ID: <367067.rc1894647181@nixpkgs.nixlore.dev>
In-Reply-To: <367067.rc1894642802@nixpkgs.nixlore.dev>
References: <367067@nixpkgs.nixlore.dev> <367067.rc1894642802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367067#discussion_r1894647181
X-GitHub-Login: kraanzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dooit-extras/package.nix b/pkgs/by-name/do/dooit-extras/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "dooit-extras";
> +  version = "0.2.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "dooit-org";
> +    repo = "dooit-extras";
> +    rev = "refs/tags/v${version}";

Got this error while building:

```
       error: function 'anonymous lambda' called without required argument 'rev'
       at /nix/store/frfyxcpzsdasdin76x83krbhpgkis8b0-source/pkgs/build-support/fetchgithub/default.nix:4:1:
            3| lib.makeOverridable (
            4| { owner, repo, rev, name ? "source"
             | ^
            5| , fetchSubmodules ? false, leaveDotGit ? null
```
