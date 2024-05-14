From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: patch to fix unlocking encrypted fs at boot with bcachefs-tools-1.7.0
Date: Tue, 14 May 2024 13:38:28 +0000
Message-ID: <310504.c2110271723@nixpkgs.nixlore.dev>
In-Reply-To: <310504@nixpkgs.nixlore.dev>
References: <310504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310504#issuecomment-2110271723
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reedriley recent kernel update to 6.9 broke this on unencrypted systems as well, including my own system.

As this patch was not working on bcachefs-tools master, I suspect this is because of that.

The upstream PR (https://github.com/koverstreet/bcachefs-tools/pull/263) since then have been updated, and I would very much be supportive of [testing it yourself](https://github.com/JohnRTitor/nix-conf/commit/548266675584fcfc63b4eb4c2dbbe1cfc2abd64f) and updating the patch on Nixpkgs. Ideally, the patch needs to be accepted on upstream first.

I had to run fsck from a NixOS ISO to fix this and then rebuild from there.
