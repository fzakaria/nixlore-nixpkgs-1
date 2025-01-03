From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mattermost: build webapp from source
Date: Fri, 03 Jan 2025 04:52:16 +0000
Message-ID: <370450.rc1901465222@nixpkgs.nixlore.dev>
In-Reply-To: <370450.rc1901462431@nixpkgs.nixlore.dev>
References: <370450@nixpkgs.nixlore.dev> <370450.rc1901462431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370450#discussion_r1901465222
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mattermost/package.nix b/pkgs/by-name/ma/mattermost/package.nix
> @@ -64,17 +107,18 @@ buildGoModule rec {
>    ];
>  
>    postInstall = ''
> -    tar --strip 1 --directory $out -xf $webapp \
> -      mattermost/{client,i18n,fonts,templates,config}

Try `nix-build -A nixosTests.mattermost`:

```
immutable # [   22.406253] systemd[1]: mattermost.service: Scheduled restart job, restart counter is at 1.
immutable # [   22.410582] systemd[1]: Starting Mattermost chat service...
immutable # [   22.450395] mattermost-pre-start[923]: jq: error: Could not open file /nix/store/wz95pscg85lwj7mlyd350lqx5f3r8srq-mattermost-9.11.6/config/config.json: No such file or directory
immutable # [   22.452419] mattermost-pre-start[923]: jq: error (at /nix/store/5av55n1nkcn56zk8jc2kf4dxh1n4gvr7-mattermost-config.json:0): object ({"PluginSet...) and null (null) cannot be multiplied
immutable # [   22.455838] systemd[1]: mattermost.service: Control process exited, code=exited, status=2/INVALIDARGUMENT
immutable # [   22.457054] systemd[1]: mattermost.service: Failed with result 'exit-code'.
immutable # [   22.461767] systemd[1]: Failed to start Mattermost chat service.
```
