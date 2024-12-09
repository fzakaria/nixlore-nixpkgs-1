From: "kaindlnetwork" <kaindlnetwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] earlyoom: Apply security recommendations from package maintainer (First attempt)
Date: Mon, 09 Dec 2024 18:06:30 +0000
Message-ID: <363597.rc1876456442@nixpkgs.nixlore.dev>
In-Reply-To: <363597.rc1876329998@nixpkgs.nixlore.dev>
References: <363597@nixpkgs.nixlore.dev> <363597.rc1876329998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363597#discussion_r1876456442
X-GitHub-Login: kaindlnetwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -149,25 +149,52 @@ in
> [...]
> +    RestrictNamespaces = "true";
> +    RestrictRealtime = "true";
> +    LockPersonality = "true";
> +    PrivateNetwork = "true";
> +    IPAddressDeny = "true";
> +    RestrictAddressFamilies = "AF_UNIX";
> +    SystemCallArchitectures = "native";
> +    SystemCallFilter = ["@system-service" "~@resources @privileged"];

`    SystemCallFilter = ["@system-service" "~@resources @privileged"];` This is in line 47-48
`    RestrictAddressFamilies = "AF_UNIX"; ` This is in line 44
`    SystemCallArchitectures = "native"; ` This is in line 46
`IPAddressDeny=any` This is in line 41

I would like to keep these lines if it is okay :)
