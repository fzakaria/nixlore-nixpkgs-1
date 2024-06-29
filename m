From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Sat, 29 Jun 2024 17:55:17 +0000
Message-ID: <321935.c2198276540@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2198276540
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco here's the relevant code-part: https://github.com/systemd/systemd/blob/main/src/nspawn/nspawn-util.c#L19-L30

In my case the fix would be to add `/nix/var/nix/profiles/system/systemd/lib/...` to that list. For my use-case (nspawn with custom store inside) this will work fine. For the normal nixos-container use-case (shared store) it probably won't (but for that we already have the env var set).

Would you accept a patch doing that (bringing this up because my use-case is rather special I think) to pkgs.systemd?
