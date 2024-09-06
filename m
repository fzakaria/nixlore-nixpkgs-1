From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-chat-downloader: update client_id
Date: Fri, 06 Sep 2024 07:44:08 +0000
Message-ID: <338961.rc1746655021@nixpkgs.nixlore.dev>
In-Reply-To: <338961.patch.fccd84a04522@nixpkgs.nixlore.dev>
References: <338961@nixpkgs.nixlore.dev> <338961.patch.fccd84a04522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338961#discussion_r1746655021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/twitch-chat-downloader/default.nix b/pkgs/applications/misc/twitch-chat-downloader/default.nix
> @@ -20,6 +20,11 @@ buildPythonApplication rec {
>      hash = "sha256-mV60ygrtQa9ZkJ2CImhAV59ckCJ7vJSA9cWkYE2xo1M=";
>    };
>  
> +  postPatch = ''
> +    substituteInPlace tcd/example.settings.json --replace-fail \
> +    jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
> +  '';

Could you link https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16 in a comment for reference as to why this change is being made?
```suggestion
  postPatch = ''
    # Update client ID for Twitch changes
    # See: <https://github.com/TheDrHax/Twitch-Chat-Downloader/pull/16>
    substituteInPlace tcd/example.settings.json \
      --replace-fail jzkbprff40iqj646a697cyrvl0zt2m6 kd1unb4b3q4t58fwlpcbzcbnm76a8fp
  '';
```
