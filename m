From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Tue, 18 Feb 2025 14:14:55 +0000
Message-ID: <271442.c2665841425@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2665841425
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error looks like it's because the user doesn't have `$HOME` set, but that could be a distraction and not the problem. If they need to be in `pulse-access`, then we should condition this list of groups:

https://github.com/NixOS/nixpkgs/blob/d74a2335ac9c133d6bbec9fc98d91a77f1604c1f/nixos/modules/services/audio/squeezelite.nix#L55

If it's just the group, you could try it locally with:

```nix
systemd.services.squeezelite.serviceConfig.SupplementaryGroups = lib.mkForce [ "audio" "pulse-access" ];
```
