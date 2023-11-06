From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nncp: 8.9.0 -> 8.10.0
Date: Mon, 06 Nov 2023 14:22:41 +0000
Message-ID: <264773.rc1383416287@nixpkgs.nixlore.dev>
In-Reply-To: <264773.rc1378777861@nixpkgs.nixlore.dev>
References: <264773@nixpkgs.nixlore.dev> <264773.rc1378777861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264773#discussion_r1383416287
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34063,8 +34063,6 @@ with pkgs;
>  
>    ninjas2 = callPackage ../applications/audio/ninjas2 { };
>  
> -  nncp = darwin.apple_sdk_11_0.callPackage ../tools/misc/nncp { };

Ah. Didn't catch that. But should we really break macOS on purpose? This apple_sdk_11_0 is needed for buildGoPackage to work. There is no other strong incentive just now to move to `pkgs/by-name` otherwise.
