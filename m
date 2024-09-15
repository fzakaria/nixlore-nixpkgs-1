From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs root snapshot not found after updating to zfs 2.2.6
Date: Sun, 15 Sep 2024 01:31:40 +0000
Message-ID: <341542.c2351276397@nixpkgs.nixlore.dev>
In-Reply-To: <341542@nixpkgs.nixlore.dev>
References: <341542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341542#issuecomment-2351276397
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The culprit here appears to be https://github.com/nixos/nixpkgs/pull/208037, as that moved zpool import to `postResumeCommands`. Changing the snapshot rollback to happen there instead of in `postDeviceCommands` resolves the issue.

I’m trying to figure out if there are any ill effects from that, but initially I don’t think so.
