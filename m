From: "msm-cert" <msm-cert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindiff: init at 8
Date: Thu, 12 Dec 2024 13:12:34 +0000
Message-ID: <359126.rc1882038786@nixpkgs.nixlore.dev>
In-Reply-To: <359126.patch.1656872d6225@nixpkgs.nixlore.dev>
References: <359126@nixpkgs.nixlore.dev> <359126.patch.1656872d6225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359126#discussion_r1882038786
X-GitHub-Login: msm-cert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bindiff/package.nix b/pkgs/by-name/bi/bindiff/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    inherit desktopItem;
> +    inherit meta;
> +  };
> +in
> +buildFHSEnv {
> +  name = "bindiff";
> +  targetPkgs = pkgs: [ pkg ];
> +  runScript = "${pkg}/opt/bindiff/bin/bindiff -ui";

Why is `-ui` flag added here automatically? I believe `bindiff` in nixos should behave exactly like `bindiff` in upstream, without non-default flags added - especially since there are use-cases for non-ui processing with bindiff
