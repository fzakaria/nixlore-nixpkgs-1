From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sh4d0wup: init at 0.11.0
Date: Fri, 04 Apr 2025 23:53:15 +0000
Message-ID: <395433.rc2029558958@nixpkgs.nixlore.dev>
In-Reply-To: <395433.rc2029286580@nixpkgs.nixlore.dev>
References: <395433@nixpkgs.nixlore.dev> <395433.rc2029286580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395433#discussion_r2029558958
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sh4d0wup/package.nix b/pkgs/by-name/sh/sh4d0wup/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  rustc,
> +  sequoia-sq,
> +  shared-mime-info,
> +  xz, # for liblzma
> +  zstd,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

```nix
rustPlatform.buildRustPackage (finalAttrs: {
  pname = "sh4d0wup";
  version = "0.11.0";

  src = fetchFromGitHub {
    owner = "kpcyrd";
    repo = "sh4d0wup";
    tag = "v${finalAttrs.version}";
    hash = "sha256-gzkh+JYwuYvdNljB6agEVd7WxqJ5lI3sseY3BlkLmXs=";
  };
})
```
