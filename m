From: "milas" <milas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openthread-border-router: init at unstable-2024-10-18
Date: Fri, 27 Dec 2024 16:44:48 +0000
Message-ID: <332296.rc1898616405@nixpkgs.nixlore.dev>
In-Reply-To: <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
References: <332296@nixpkgs.nixlore.dev> <332296.patch.0c4c97066d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332296#discussion_r1898616405
X-GitHub-Login: milas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/openthread-border-router.nix b/nixos/modules/services/home-automation/openthread-border-router.nix
> @@ -0,0 +1,234 @@
> [...]
> +    "debug" = 7;
> +  };
> +  logLevel = lib.getAttr cfg.logLevel logLevelMappings;
> +in
> +{
> +  meta.maintainers = with lib.maintainers; [ mrene ];
> +
> +  options.services.openthread-border-router = {

EDIT: Hmm...it looks like the port number for the listening service is dynamic. I was confused and thought `49154` was hardcoded somewhere (note: there ARE other hardcoded ports in OpenThread code 🙈) but I think now it's simply from the "Dynamic and/or Private Ports (49152-65535)" range and shows up a lot in the OpenThread docs by coincidence.

Frustratingly, from what I can tell, it's not clear if this is customizable after compile-time, which makes this tricky.

---

Original comment:

I think we also need an `openFirewall` option:
```nix
networking.firewall.allowedUDPPorts = [
    49154
];
```

I don't think it makes sense to have firewall options for REST/web.

In a VM/lab environment, the admin should add `allowedTCPPorts` for `web.listenPort` / `rest.listenPort` themselves.
