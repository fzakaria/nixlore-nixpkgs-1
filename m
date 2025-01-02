From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.localtuya: init at 2024.12.1
Date: Thu, 02 Jan 2025 17:04:44 +0000
Message-ID: <369945.r2527918621@nixpkgs.nixlore.dev>
In-Reply-To: <369945@nixpkgs.nixlore.dev>
References: <369945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369945#pullrequestreview-2527918621
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> For what its worth, i removed the rospogrigio instance from HA (ignoring the fact it was in use), added the xZetsubou as a custom repo and installed the xZetsubou instance. restarted HA and all my lights are still working without reprovisioning anything.

Switch worked with no issue for my air humidifier. That's great since you need a dev API service to be able to readd your devices which expires after 6 months.

Overlay i used:
```nix
home-assistant-custom-components = super.home-assistant-custom-components // {
  localtuya = super.callPackage (import "${
      super.fetchFromGitHub {
        owner = "NixOS";
        repo = "nixpkgs";
        rev = "a34e0f92f7f721886eb1b310c28aa94ce087a664";
        sha256 = "sha256-u1GsB51kBXZy747OkM9iet4MzbpHmKVxynkBSb2FLXo=";
      }
    }/pkgs/servers/home-assistant/custom-components/hass-localtuya/package.nix") { };
};
```

---

**Side note**: Put the file in the same location `pkgs/servers/home-assistant/custom-components/localtuya/package.nix` so the old integration get's replaced and no input form user has to be made since it just works with the maintained version.

Reviewed-by: rhoriguchi <rhoriguchi@users.noreply.github.com>
