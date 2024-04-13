From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.9.2 -> 1.10.0
Date: Sat, 13 Apr 2024 22:12:31 +0000
Message-ID: <303548.rc1564283932@nixpkgs.nixlore.dev>
In-Reply-To: <303548.patch.2a16ac4174ea@nixpkgs.nixlore.dev>
References: <303548@nixpkgs.nixlore.dev> <303548.patch.2a16ac4174ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303548#discussion_r1564283932
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -22,16 +22,16 @@
> [...]
>  
>    src = fetchFromGitea {
>      domain = "codeberg.org";
>      owner = "dnkl";
> -    repo = pname;
> -    rev = version;
> -    hash = "sha256-X1P/ghX97KCQcrNk44Cy2IAGuZ8DDwHBWzh1AHLDvd4=";
> +    repo = finalAttrs.pname;

```suggestion
    repo = "fuzzel";
```

`fuzzel` is a fixed value here, and you'll not expect something like `overrideAttrs { pname = "fuzzel-wrapped"; }` to break.
