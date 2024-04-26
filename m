From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Fri, 26 Apr 2024 16:09:07 +0000
Message-ID: <306946.rc1581246902@nixpkgs.nixlore.dev>
In-Reply-To: <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev> <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#discussion_r1581246902
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtaudio_6/package.nix b/pkgs/by-name/rt/rtaudio_6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "rtaudio";
> +  version = "6.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "thestk";
> +    repo = "rtaudio";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```

prevents confusing the update bots/scripts
