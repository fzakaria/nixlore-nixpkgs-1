From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [broken] livekit-libwebrtc: m114 -> 125-unstable-2025-03-24
Date: Fri, 04 Apr 2025 14:07:21 +0000
Message-ID: <396016.rc2028881921@nixpkgs.nixlore.dev>
In-Reply-To: <396016@nixpkgs.nixlore.dev>
References: <396016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396016#discussion_r2028881921
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/livekit-libwebrtc/sources.nix b/pkgs/by-name/li/livekit-libwebrtc/sources.nix
> @@ -9,68 +11,69 @@ let
>      "src" = fetchFromGitHub {
>        owner = "webrtc-sdk";
>        repo = "webrtc";
> -      rev = "dac8015ce039c8658706b222746808f01968256b";
> -      hash = "sha256-T5syfRzX/LfvEllVurzZPKffkciTd2inUEC2py78ZPA=";
> +      rev = "m125_release";

This must use the commit rev instead of the branch name to ensure we don't end up with hash mismatches.

```suggestion
      # m125_release
      rev = "7ec4c03bff7f7ce117dc9100f081d031d946d995";
```
