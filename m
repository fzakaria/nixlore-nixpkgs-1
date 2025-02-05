From: "nshalman" <nshalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch,cwtch-ui: Update to latest versions 0.1.5 and 1.15.4
Date: Wed, 05 Feb 2025 03:27:08 +0000
Message-ID: <365434.rc1942196170@nixpkgs.nixlore.dev>
In-Reply-To: <365434.patch.2cf1cfd34d9b@nixpkgs.nixlore.dev>
References: <365434@nixpkgs.nixlore.dev> <365434.patch.2cf1cfd34d9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365434#discussion_r1942196170
X-GitHub-Login: nshalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwtch/package.nix b/pkgs/by-name/cw/cwtch/package.nix
> @@ -30,14 +30,15 @@ buildGoModule rec {
>  
>    buildPhase = ''
>      runHook preBuild
> -    make linux
> +    make libCwtch.so

I tested and confirmed that you could change this to:
```EXPERIMENTS="serverExperiment" make libCwtch.so```

And that would enable it to host a Server.
Reference: https://git.openprivacy.ca/cwtch.im/autobindings#experiments
