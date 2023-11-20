From: "mindstorms6" <mindstorms6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: Add adaptive_lighting custom component
Date: Mon, 20 Nov 2023 22:32:26 +0000
Message-ID: <268756.rc1399829404@nixpkgs.nixlore.dev>
In-Reply-To: <268756.rc1399814700@nixpkgs.nixlore.dev>
References: <268756@nixpkgs.nixlore.dev> <268756.rc1399814700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268756#discussion_r1399829404
X-GitHub-Login: mindstorms6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix b/pkgs/servers/home-assistant/custom-components/adaptive-lighting/default.nix
> @@ -0,0 +1,28 @@
> +{ lib
> +, fetchFromGitHub
> +, buildHomeAssistantComponent
> +, home-assistant
> +}:
> +
> +buildHomeAssistantComponent rec {
> +  pname = "adaptive-lighting";

I have no opinions here - but just from a "how the previous one worked":

`prometheus-sensor` uses the `pname` of `prometheus-sensor` but has it's domain set to `prometheus_sensor` in it's `manifest.json`

https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/custom-components/prometheus-sensor/default.nix#L7

https://github.com/mweinelt/ha-prometheus-sensor/blob/main/custom_components/prometheus_sensor/manifest.json#L2

But will defer to whatever yall decide :)
