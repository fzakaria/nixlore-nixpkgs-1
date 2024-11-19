From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.xiaomi_miot: 0.7.21 -> 0.7.23
Date: Tue, 19 Nov 2024 03:45:13 +0000
Message-ID: <356947.rc1847597088@nixpkgs.nixlore.dev>
In-Reply-To: <356947.rc1847564176@nixpkgs.nixlore.dev>
References: <356947@nixpkgs.nixlore.dev> <356947.rc1847564176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356947#discussion_r1847597088
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix b/pkgs/servers/home-assistant/custom-components/xiaomi_miot/package.nix
> @@ -2,29 +2,33 @@
> [...]
> +    hash = "sha256-PTjkKuK+DAOmKREr0AHjFXzy4ktguD4ZOHcWuLedLH0=";
>    };
> 
> -  propagatedBuildInputs = [
> +  # Need `hap-python` or:
> +  #   File "/nix/store/...-homeassistant-2024.11.1/lib/python3.12/site-packages/homeassistant/components/homekit/__init__.py", line 16, in <module>
> +  #    from pyhap import util as pyhap_util
> +  # ModuleNotFoundError: No module named 'pyhap'

> Means you need to configure `services.home-assistant.extraComponents = [ "homekit" ]` to provide the dependencies for the component.

Thanks.

Should I add this to `meta.longDescription` as a note?
