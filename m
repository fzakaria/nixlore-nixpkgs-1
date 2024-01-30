From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pyload: init module
Date: Tue, 30 Jan 2024 07:22:33 +0000
Message-ID: <276547.rc1470695183@nixpkgs.nixlore.dev>
In-Reply-To: <276547.rc1459971978@nixpkgs.nixlore.dev>
References: <276547@nixpkgs.nixlore.dev> <276547.rc1459971978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276547#discussion_r1470695183
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pyload.nix b/nixos/modules/services/networking/pyload.nix
> @@ -0,0 +1,145 @@
> [...]
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@resources" "~@privileged" ];
> +        UMask = "0002";
> +        CapabilityBoundingSet = [
> +          "~CAP_BLOCK_SUSPEND"

I guess it doesn't matter too much, as long as it works. I'll mark it as resolved
