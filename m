From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Tue, 21 Nov 2023 10:46:30 +0000
Message-ID: <268729.rc1400385591@nixpkgs.nixlore.dev>
In-Reply-To: <268729.rc1399439498@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.rc1399439498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1400385591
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

This is because multiple components can't really share the same `custom_components/<domain>/` directory. At least I think that it wouldn't work.
