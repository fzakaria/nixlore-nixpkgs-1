From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-chat-downloader: update client_id
Date: Thu, 05 Sep 2024 17:39:20 +0000
Message-ID: <338961.rc1745931928@nixpkgs.nixlore.dev>
In-Reply-To: <338961.patch.fccd84a04522@nixpkgs.nixlore.dev>
References: <338961@nixpkgs.nixlore.dev> <338961.patch.fccd84a04522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338961#discussion_r1745931928
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/twitch-chat-downloader/default.nix b/pkgs/applications/misc/twitch-chat-downloader/default.nix
> @@ -20,6 +21,14 @@ buildPythonApplication rec {
> [...]
>    };
>  
> +  patches = [
> +    # Updates client_id
> +    (fetchpatch {
> +      url = "https://github.com/TheDrHax/Twitch-Chat-Downloader/commit/23de61a0221d3796b706774283111734dd2338e6.patch";
> +      hash = "sha256-qwFRyV1MeC4Isc2gVEYStr6ytP7EzN5WuZOwQ8KOqTc=";
> +    })

We generally like to avoid `fetchpatch`ing unmerged PRs since GitHub can garbage collect the commits. Usually we would vendor the `.patch` file in the tree instead, but since this is so trivial you could just put `substituteInPlace tcd/example.settings.json --replace-fail old_client_id new_client_id` in a `postPatch` phase instead.
