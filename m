From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 30 Mar 2025 10:23:09 +0000
Message-ID: <354032.rc2020117966@nixpkgs.nixlore.dev>
In-Reply-To: <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev> <354032.patch.e9b138453b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#discussion_r2020117966
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird/proxy.nix b/nixos/modules/services/networking/netbird/proxy.nix
> @@ -0,0 +1,106 @@
> [...]
> +{
> +  options.services.netbird.server.proxy = {
> +
> +    enableNginx = mkEnableOption "Nginx reverse-proxy for the netbird signal service";
> +
> +    signalAddress = mkOption {
> +      type = str;
> +      description = "The external address to reach the signal service.";

What's that address? If it's IP, we have types for that which are stricter than just string.

Assuming it is, I'd reflect that in the wording:

```suggestion
      description = "External IP address to reach the signal service.";
```

(Prefixing "The" to all entries adds no information, and I suggest leaving that out.)
