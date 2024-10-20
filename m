From: "Titaniumtown" <Titaniumtown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Sun, 20 Oct 2024 20:26:00 +0000
Message-ID: <350069.rc1807936673@nixpkgs.nixlore.dev>
In-Reply-To: <350069@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1807936673
X-GitHub-Login: Titaniumtown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/wivrn/default.nix b/pkgs/applications/video/wivrn/default.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "wivrn";
> +    repo = "wivrn";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-mxvfwp/9CUoc6tU3KW257qlpXEZu7tK33jxn1TjAZYc=";
> +  };
> +

```suggestion

        patches = [
          (pkgs.fetchurl {
            url = "https://github.com/WiVRn/WiVRn/commit/be95ec84b56794ca8d97bb8b21dec6443ba57bc4.diff";
            sha256 = "1tNQ57XIki0bomNG5xg+/4YbgKanrM5LOQvvCmZQFhw=";
          })
        ];

```
