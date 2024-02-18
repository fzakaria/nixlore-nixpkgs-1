From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inochi-creator: init at 0.8.4, inochi-session: init at 0.8.3
Date: Sun, 18 Feb 2024 12:34:21 +0000
Message-ID: <288841.rc1493755869@nixpkgs.nixlore.dev>
In-Reply-To: <288841.rc1493694336@nixpkgs.nixlore.dev>
References: <288841@nixpkgs.nixlore.dev> <288841.rc1493694336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288841#discussion_r1493755869
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inochi2d/generic.nix b/pkgs/applications/misc/inochi2d/generic.nix
> @@ -0,0 +1,114 @@
> [...]
> +let
> +  cimgui-src = fetchFromGitHub {
> +    owner = "Inochi2D";
> +    repo = "cimgui";
> +    rev = "49bb5ce65f7d5eeab7861d8ffd5aa2a58ca8f08c";
> +    hash = "sha256-XcnZbIjwq7vmYBnMAs+cEpJL8HB8wrL098FXGxC+diA=";
> +    fetchSubmodules = true;
> +  };

`cimgui` is not a submodule of `inochi-session` or `inochi-creator`, but it's a submodule of `i2d-imgui`.
However `i2d-cimgui` is currently only used as a `dub` dependency, which doesn't know it's a git repo.

Upstream solves it in its builder by not using `dub` directly
https://github.com/Inochi2D/inochi-session/blob/755015c5c4a68cbe647ad4588955cbc13646d32a/.github/workflows/build-and-release.yml#L37

Or by manually fetching the submodules https://github.com/Inochi2D/i2d-imgui/blob/e34f8ba04c0085be7ee83a8df200cf2ffb30bfd3/deps/CMakeLists.txt#L7

I do it this way because this way the auto-generated `deps.nix` doesn't need to be changed.
