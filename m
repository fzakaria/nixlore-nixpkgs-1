From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Create yarnBuildHook and yarnConfigHook
Date: Mon, 10 Jun 2024 11:40:11 +0000
Message-ID: <318015.c2158113946@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015#issuecomment-2158113946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to confirm: did you check for potential update scripts where we can drop dowloading the package.json file fron upstream?

Good comment. The files I touched in the meantime don't have an updateScript, but those who do are:

```
pkgs/applications/office/micropad/update.sh
pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/update.sh
pkgs/servers/jellyseerr/update.sh
pkgs/servers/matrix-appservice-discord/update.sh
pkgs/tools/admin/meshcentral/update.sh
```

And most of them do download the `package.json` file and sometimes even `yarn.lock`. I noted this list in the TODO of the first comment of the PR.
