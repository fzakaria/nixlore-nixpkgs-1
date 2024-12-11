From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/earlyoom: apply upstream security recommendations
Date: Wed, 11 Dec 2024 12:22:02 +0000
Message-ID: <363918.rc1880102535@nixpkgs.nixlore.dev>
In-Reply-To: <363918.patch.12fb93f6c189@nixpkgs.nixlore.dev>
References: <363918@nixpkgs.nixlore.dev> <363918.patch.12fb93f6c189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363918#discussion_r1880102535
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/earlyoom.nix b/nixos/modules/services/system/earlyoom.nix
> @@ -149,25 +149,58 @@ in
> [...]
> +      RestrictNamespaces = true;
> +      RestrictRealtime = true;
> +      LockPersonality = true;
> +      PrivateNetwork = true;
> +      IPAddressDeny = true;
> +      RestrictAddressFamilies = "AF_UNIX";
> +      SystemCallArchitectures = "native";
> +      SystemCallFilter = ["@system-service" "~@resources @privileged"];

How come there is `~@resources`? I don't see that in https://github.com/rfjakob/earlyoom/blob/master/earlyoom.service.in

```suggestion
      SystemCallFilter = [
        "@system-service process_mrelease"
        "~@privileged"
      ];
```
