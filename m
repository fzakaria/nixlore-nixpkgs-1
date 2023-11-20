From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Mon, 20 Nov 2023 16:14:05 +0000
Message-ID: <268729.rc1399439498@nixpkgs.nixlore.dev>
In-Reply-To: <268729.r1740109097@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.r1740109097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1399439498
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/tapo-p100/default.nix b/pkgs/servers/home-assistant/custom-components/tapo-p100/default.nix
> @@ -0,0 +1,28 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  buildHomeAssistantComponent,
> +  plugp100,
> +}:
> +buildHomeAssistantComponent rec {
> +  pname = "tapo-p100";

I'm kinda wondering whether the `pname` should match the domain as specified in the `manifest.json`.

https://github.com/petretiandrea/home-assistant-tapo-p100/blob/main/custom_components/tapo/manifest.json#L2

I don't have enough experience to make the call here, but I think this could prevent name squatting, because two custom components can't use the same domain from what I can tell.
