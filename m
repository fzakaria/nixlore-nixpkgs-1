From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncyomi: init at 0.3.8
Date: Thu, 04 Apr 2024 22:37:48 +0000
Message-ID: <301155.rc1552534494@nixpkgs.nixlore.dev>
In-Reply-To: <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
References: <301155@nixpkgs.nixlore.dev> <301155.patch.8495135925ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301155#discussion_r1552534494
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncyomi/package.nix b/pkgs/by-name/sy/syncyomi/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +buildGoModule rec {
> +  pname = "syncyomi";
> +  version = "0.3.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "SyncYomi";
> +    repo = "SyncYomi";
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```

prevents the update bots from confusing branches vs tags
