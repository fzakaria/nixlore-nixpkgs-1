From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-cosmic,cosmic-*: disable automatic updates
Date: Sat, 26 Apr 2025 10:16:00 +0000
Message-ID: <401861.r2795883641@nixpkgs.nixlore.dev>
In-Reply-To: <401861@nixpkgs.nixlore.dev>
References: <401861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401861#pullrequestreview-2795883641
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would request `cosmic-icons` to be exempt from this, as they haven't needed any manual intervention in quite a while now. 

Also this doesn't seem to be the right approach for me - unless I missed something.
Why do we manually opt in for automatic updates in every package:
```
updateScript = nix-update-script {
     extraArgs = [
       "--version"
       "unstable"
       "--version-regex"
       "epoch-(.*)"
     ];
   };
```
Requesting that every unstable update should be updated and at the same time we mark them with `# nixpkgs-update: no auto update` skipping the update we requested.
We could just remove the update script, could we not?
