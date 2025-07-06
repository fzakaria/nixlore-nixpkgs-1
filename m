From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm.fetchDeps: non-deterministic hash
Date: Sun, 06 Jul 2025 14:50:59 +0000
Message-ID: <422889.c3041876585@nixpkgs.nixlore.dev>
In-Reply-To: <422889@nixpkgs.nixlore.dev>
References: <422889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422889#issuecomment-3041876585
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @jfraudeau, that was very helpful!

I get the `sha256-pujz8LubvkaLuRcJgCc/agDDiiJEqJ9JqPcC+nvs1kU=` hash with:
- the docker command you provided
- when I build your repro in my `~`, which is on the same physical drive as my `/nix/store`
- when I build your repro in my `/hdd` mount, which is on a different physical drive

In those builds, the permission of `v10/files/08/8 57352b7958603e77f9b30b27a6ace21861cefd25969ce4c7b669e635cddd71a94dc0f1a072172fdab63f719004e0f4a8bcc291668174e79e92f2a6351a61b` is 444, while in the npm registry downloaded .tgz the permission is 644 for the corresponding `lib/cli.js`

I'm curious how could I make a nix built pnpm store with that 644 permission. Where is `/nix` on your laptop and CI worker? IIUC I should get 644 too

Regardless, I'll make something like a `pnpm.fetchDeps_2` (if we don't find a better name) that sets the permissions in `fixupPhase`
