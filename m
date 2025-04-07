From: "haylinmoore" <haylinmoore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bevy_skein: init at 0.1.4
Date: Mon, 07 Apr 2025 15:38:46 +0000
Message-ID: <396769.rc2031522727@nixpkgs.nixlore.dev>
In-Reply-To: <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
References: <396769@nixpkgs.nixlore.dev> <396769.patch.5ae916e2045d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396769#discussion_r2031522727
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bevy_skein/package.nix b/pkgs/by-name/be/bevy_skein/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "bevy_skein";
> +  version = "0.2.0-rc.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rust-adventure";
> +    repo = "skein";
> +    rev = "main";

this should be pinned to a specific commit or tag, if we choose to use the latest release [v0.1.3](https://github.com/rust-adventure/skein/releases/tag/blender-v0.1.3) from yesterday, we would change this line to
```
tag = "v${version}";
```
