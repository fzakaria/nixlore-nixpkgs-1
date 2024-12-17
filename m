From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] switch-to-configuration: Better handling of socket-activated units
Date: Tue, 17 Dec 2024 16:10:25 +0000
Message-ID: <359724.rc1888809462@nixpkgs.nixlore.dev>
In-Reply-To: <359724.patch.878be9c20b28@nixpkgs.nixlore.dev>
References: <359724@nixpkgs.nixlore.dev> <359724.patch.878be9c20b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359724#discussion_r1888809462
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-lib.nix b/nixos/lib/systemd-lib.nix
> @@ -579,6 +579,8 @@ in rec {
>        '' else "")
>         + optionalString (def ? stopIfChanged && !def.stopIfChanged) ''
>           X-StopIfChanged=false
> +       '' + optionalString (def ? notSocketActivated && def.notSocketActivated) ''
> +         X-NotSocketActivated=true

Indentation here also seems a little off. Though I'm not sure how to fix this one :P
