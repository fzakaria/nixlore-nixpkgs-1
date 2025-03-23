From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cosmic-session: fix dconf profile, 1.0.0-alpha.2 -> 1.0.0-alpha.6
Date: Sun, 23 Mar 2025 08:20:51 +0000
Message-ID: <392291.rc2009045339@nixpkgs.nixlore.dev>
In-Reply-To: <392291.patch.dc1675f8bd98@nixpkgs.nixlore.dev>
References: <392291@nixpkgs.nixlore.dev> <392291.patch.dc1675f8bd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392291#discussion_r2009045339
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-session/package.nix b/pkgs/by-name/co/cosmic-session/package.nix
> @@ -8,19 +8,20 @@
> [...]
> +  version = "1.0.0-alpha.6";
>  
>    src = fetchFromGitHub {
>      owner = "pop-os";
> -    repo = "cosmic-session";
> -    rev = "epoch-${version}";
> -    hash = "sha256-rkzcu5lXKVQ5RfilcKQjTzeKZv+FpqrtARZgGGlYKK4=";
> +    repo = oldAttrs.pname;

```suggestion
    repo = "cosmic-session";
```
Avoid `repo = pname`
