From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 09:15:39 +0000
Message-ID: <312338.rc1604612133@nixpkgs.nixlore.dev>
In-Reply-To: <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1604612133
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "2024-05-17-unstable";
> +
> +  src = fetchFromGitHub {
> +    owner = "pijulius";
> +    repo = "picom";
> +    rev = "e7b14886ae644aaa657383f7c4f44be7797fd5f6";
> +    sha256 = "1xi7bk8yicdvpn17cjws9q4xff8dcgl664i6pkdyhfwwg3j6j1b1";
> +    fetchSubmodules = true;

Nit: this repo doesn't use submodules, so fetchSubmodules can be removed (yes there is a .gitmodules file, but it's been empty for 5 years).
Also prefer `hash`. 
```suggestion
    hash = "sha256-YQVp5HicO+jbvCYSY+hjDTnXCU6aS3aCvbux6NFcJ/Y=";
```
