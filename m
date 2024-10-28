From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/frigate: Clear cache directory before start
Date: Mon, 28 Oct 2024 22:35:47 +0000
Message-ID: <337520.rc1819857286@nixpkgs.nixlore.dev>
In-Reply-To: <337520.patch.d594ccbfd3b6@nixpkgs.nixlore.dev>
References: <337520@nixpkgs.nixlore.dev> <337520.patch.d594ccbfd3b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337520#discussion_r1819857286
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -412,6 +412,7 @@ in
>          intel-gpu-tools
>        ];
>        serviceConfig = {
> +        ExecStartPre = "-rm /var/cache/frigate/*.mp4";

```suggestion
        ExecStartPre = "rm /var/cache/frigate/*.mp4";
```
