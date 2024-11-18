From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] task-keeper: init at 0.27.0
Date: Mon, 18 Nov 2024 17:53:48 +0000
Message-ID: <352935.rc1847022092@nixpkgs.nixlore.dev>
In-Reply-To: <352935.patch.f6751bc435bd@nixpkgs.nixlore.dev>
References: <352935@nixpkgs.nixlore.dev> <352935.patch.f6751bc435bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352935#discussion_r1847022092
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/task-keeper/package.nix b/pkgs/by-name/ta/task-keeper/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "task-keeper";
> +  version = "0.25.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "linux-china";
> +    repo = "task-keeper";
> +    rev = "8b6d5432289dcb90f21b5d2a5d0a0338aa4c95b1";

```suggestion
    rev = "refs/tags/v${version}";
```
And add `rec` after `buildRustPackage`
