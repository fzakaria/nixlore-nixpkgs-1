From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/outline: add discord auth
Date: Sun, 06 Jul 2025 16:46:47 +0000
Message-ID: <422943.rc2188463874@nixpkgs.nixlore.dev>
In-Reply-To: <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
References: <422943@nixpkgs.nixlore.dev> <422943.patch.fe16ed6e3bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422943#discussion_r2188463874
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -709,6 +746,12 @@ in
>              SLACK_MESSAGE_ACTIONS = builtins.toString cfg.slackIntegration.messageActions;
>            })
>  
> +          (lib.mkIf (cfg.discordAuthentication != null) {

```suggestion
          (lib.mkIf (cfg.discordAuthentication != { }) {
```
