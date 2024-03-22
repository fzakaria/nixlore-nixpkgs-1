From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 18969 -> 19017
Date: Fri, 22 Mar 2024 10:38:28 +0000
Message-ID: <298004.rc1535381394@nixpkgs.nixlore.dev>
In-Reply-To: <298004.patch.dea43209e2dc@nixpkgs.nixlore.dev>
References: <298004@nixpkgs.nixlore.dev> <298004.patch.dea43209e2dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298004#discussion_r1535381394
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
> @@ -3,22 +3,29 @@
> [...]
>        rev = version;
> -      sha256 = "sha256-RFZGRTDdWP/goH/Ev16nhq1SjxYkfFr3djwSrotK7Fo=";
> +      sha256 = "sha256-Pb4EAyvERz6kP3EmkgmUy/58KQHhBJmZJvpAj72GCIk=";
>      };
>    };
> +
> +  # Needed as of version 19017.
> +  baseJavaOpts = toString [

What about moving `-Djosm.restart=true -Djava.net.useSystemProxies=true` here as well?
