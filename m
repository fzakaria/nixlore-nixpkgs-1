From: "nyawox" <nyawox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.tapo: init at 2.11.0 python3Packages.plugp100: init at 3.13.1
Date: Fri, 24 Nov 2023 03:13:42 +0000
Message-ID: <268729.rc1403901987@nixpkgs.nixlore.dev>
In-Reply-To: <268729.rc1399439498@nixpkgs.nixlore.dev>
References: <268729@nixpkgs.nixlore.dev> <268729.rc1399439498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268729#discussion_r1403901987
X-GitHub-Login: nyawox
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

After giving it some thought, I believe that's a good idea since we shouldn't be limited to adding components only from something like HACS default repository and HACS official repository handles like [this](https://github.com/hacs/default/blob/master/integration) anyways.
I don't know much of the details, just learning now. Looking through [this](https://github.com/home-assistant/developers.home-assistant/issues/570) and [official documentation](https://developers.home-assistant.io/docs/creating_integration_manifest/), it appears that the domain name is used as the component's namespace and must be unique for official components. Though, this may not apply to custom components that can also be installed from custom repositories.
I can't speak if that's generally considered redundant as nix package name. I'm personally fine using that package naming.
Also that can easily allow packaging forks in case the upstream becomes unmaintained like [this component](https://github.com/yutoyazaki/hass-nature-remo) (look at network graph for maintained forks)
