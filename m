From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: fix nix-update-script version-regex and webapp auto-update
Date: Tue, 18 Jun 2024 15:20:02 +0000
Message-ID: <316812.rc1644648330@nixpkgs.nixlore.dev>
In-Reply-To: <316812.patch.1451a58a57e1@nixpkgs.nixlore.dev>
References: <316812@nixpkgs.nixlore.dev> <316812.patch.1451a58a57e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316812#discussion_r1644648330
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -37,6 +37,10 @@ buildGoModule rec {
>      hash = "sha256-ZlvO/7kdMopIHBDdFp6wSQCR+NobGdDC6PcVd1iG16E=";
>    };
>  
> +  # Makes nix-update-script pick up the fetchurl for the webapp.
> +  # https://github.com/Mic92/nix-update/blob/master/nix_update/eval.py#L190

```suggestion
  # https://github.com/Mic92/nix-update/blob/dacee6fb5792ff7b671e8dee855772606c91dfc6/nix_update/eval.py#L190
```

nit: might be good to make this a permalink, since it refers to a specific line (and i feel linking to a potentially outdated version of `nix-update`, but to the correct place inside, is probably better than linking to the current version of `nix-update` in some random unhelpful place in case the code there has moved)
