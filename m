From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parsec-bin: Add darwin support
Date: Wed, 15 May 2024 00:24:05 +0000
Message-ID: <308204.rc1600804166@nixpkgs.nixlore.dev>
In-Reply-To: <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
References: <308204@nixpkgs.nixlore.dev> <308204.patch.cceeee93ff0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308204#discussion_r1600804166
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/parsec/default.nix b/pkgs/applications/misc/parsec/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +    hash = "sha256-xTtg0WW9XKN6VNxZzZWQ8ydzdy2XW5ZuHJs1DO2muLY=";
> +  }
> +  else {
> +    pname = "parsec-bin";
> +    version = "150_93b";
> +    url = "https://web.archive.org/web/20240329180120/https://builds.parsec.app/package/parsec-linux.deb";
> +    hash = "sha256-wfsauQMubnGKGfL9c0Zee5g3nn0eEnOFalQNL3d4weE=";
> +  }

Missing the call to `generic.nix`. It's a subtle distinction but `hostPlatform` is suitable over `targetPlatform` here.
```suggestion
{ hostPlatform, callPackage }:
callPackage ./generic.nix {} (
  if hostPlatform.isDarwin
  then {
    pname = "parsec-bin";
    version = "150_93c";
    url = "https://archive.org/download/20240430150_93C/parsec-macos.pkg";
    hash = "sha256-xTtg0WW9XKN6VNxZzZWQ8ydzdy2XW5ZuHJs1DO2muLY=";
  }
  else {
    pname = "parsec-bin";
    version = "150_93b";
    url = "https://web.archive.org/web/20240329180120/https://builds.parsec.app/package/parsec-linux.deb";
    hash = "sha256-wfsauQMubnGKGfL9c0Zee5g3nn0eEnOFalQNL3d4weE=";
  }
)
```
