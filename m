From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bCacheFS background target for Nix Store
Date: Mon, 03 Jun 2024 07:10:40 +0000
Message-ID: <316826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316826
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't technically a bug but more of a feature request.

I was looking at https://github.com/koverstreet/bcachefs-tools/issues/235 And I noticed that you can set a background target *per folder or file*

Since NixOS has a lot of churn in the `/nix/store`, it can somtimes lead to a situation where performance is temporarily degraded.

I havn't found any way to do this, but I think it would be fantastic to enable, through nix, the ability to do `sudo bcachefs setattr --background_target=ssd /nix/store/` which sets where the files should be stored. This can't be done at the moment, since the store is read only, but it would enable one to ensure high performance access to the nix store on a bCacheFS system.

(Alternatively it could shove the store onto a HDD or some other device in the array specifically set aside for the explicit purpose)

So basically what I am asking for is a way to do this - Unless there already is one that I've missed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316826
