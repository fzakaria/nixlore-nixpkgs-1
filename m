From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nextcloud: use LoadCredential to read secrets
Date: Wed, 05 Mar 2025 22:44:53 +0000
Message-ID: <367433.rc1982292394@nixpkgs.nixlore.dev>
In-Reply-To: <367433.rc1961997944@nixpkgs.nixlore.dev>
References: <367433@nixpkgs.nixlore.dev> <367433.rc1961997944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367433#discussion_r1982292394
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -78,60 +78,73 @@ in
> [...]
> -        User = "nextcloud";
> -        Group = "nextcloud";
> -        RuntimeDirectory = [ "nextcloud-notify_push" ];
> -        Restart = "on-failure";
> -        RestartSec = "5s";
> -        Type = "notify";
> +
> +      nextcloud-notify_push_setup = {

It seems as if that also modifies the app's configuration: https://github.com/nextcloud/notify_push/blob/main/lib/Command/Setup.php#L51-L52

The NEXTCLOUD_URL seems to eb read by the Rust part only.
In fact, when replacing this with `${coreutils}/bin/true`, I get

```
client # Error:
client #   × notify_push app doesn't seem to be enabled or setup
```

whilst running the test.
