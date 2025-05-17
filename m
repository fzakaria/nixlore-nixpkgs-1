From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 08:08:42 +0000
Message-ID: <406725.rc2094053030@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2093982717@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2093982717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2094053030
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,98 @@
> [...]
> +        NonBlocking = true;
> +        Requires = "nordvpnd.socket";
> +        Restart = "on-failure";
> +        RestartSec = 5;
> +        RuntimeDirectory = "nordvpn";
> +        RuntimeDirectoryMode = "0750";
> +        StateDirectory = "nordvpn";
> +        User = "nordvpn";

Previously, I tried the following configuration:

```
DynamicUser = true;
SupplementaryGroups = [ "nordvpn" ];
```

This required `sudo nordvpn c` because the dynamic user `nordvpnd` was not recognized as part of the `nordvpn` group in the system’s group database, preventing access to the NordVPN socket.

I also attempted:

```
DynamicUser = true;
Group = "nordvpn";
```

This required a static `nordvpn` group, making a static user preferable. Additionally, `DynamicUser` caused DNS resolution failures ("Transport endpoint is not connected"), likely due to Polkit-related policy issues, resulting in service failures.
