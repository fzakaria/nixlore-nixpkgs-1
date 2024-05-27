From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: allow for jobservers across multiple nix builds
Date: Mon, 27 May 2024 02:34:04 +0000
Message-ID: <314888.rc1615410789@nixpkgs.nixlore.dev>
In-Reply-To: <314888.patch.742725ba2372@nixpkgs.nixlore.dev>
References: <314888@nixpkgs.nixlore.dev> <314888.patch.742725ba2372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314888#discussion_r1615410789
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,476 @@
> [...]
> +    unsigned tokens_held{0};
> +    unsigned limit{std::numeric_limits<unsigned>::max()};
> +    PollHandle poll;
> +};
> +
> +struct stat jobserver_st = {
> +    .st_ino = FUSE_ROOT_ID,
> +    .st_mode = S_IFREG | 0660,

```suggestion
    .st_mode = S_IFREG | 0666,
```
won't work otherwise
