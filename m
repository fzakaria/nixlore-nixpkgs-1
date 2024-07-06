From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nspawn: cgroupsv2 by default
Date: Sat, 06 Jul 2024 23:02:43 +0000
Message-ID: <321935.c2212037175@nixpkgs.nixlore.dev>
In-Reply-To: <321935@nixpkgs.nixlore.dev>
References: <321935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321935#issuecomment-2212037175
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, `/nix/var/nix/profiles/system/systemd` is not a path we would normally use. Normally we'd use `/run/current-system`, as this *definitely* refers to the intended system derivation, which could be any generation from any profile (or no profile at all), not just the latest from the `system` profile. So I'm not sure if that's correct or not for this particular use case. Of course, presumably this is meant for container images though, which won't have runtime things like `/run/current-system` yet, so that makes it tough. @flokli do you have any thoughts?
