From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocis-bin: 5.0.5 -> 7.1.0
Date: Sat, 08 Mar 2025 14:32:27 +0000
Message-ID: <388222.c2708310587@nixpkgs.nixlore.dev>
In-Reply-To: <388222@nixpkgs.nixlore.dev>
References: <388222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388222#issuecomment-2708310587
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danth @bhankas I fixed the update script, looks like it had broken because I added one to many #'s at the top :monkey_face: I fixed it, and added some print statements that will show up in the bot logs. 

In any case we have a decision to make 7.1.0 is the new Production (aka stable) version. The [list of changes for 5.x -> 7.x](https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html#version-5-0-x-to-7-0-0) doesn't look wild, in fact there are no major breaking changes (caveat below)

However ocis comes with its own upgrade guide: https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html#version-5-0-x-to-7-0-0 

Notably deprecated env vars have been removed, which people might be using. 

This PR is marked as a draft, because we need to update the nixos module at the same time so that users on 5.x remain on 5.x until they are ready to move to 7.x.

I think we need to support multiple package versions, like the [nextcloud](https://github.com/NixOS/nixpkgs/blob/e8678650e3686b8bb6e0b9bae13412f47dd53271/pkgs/servers/nextcloud/default.nix) or postgres pkgs:

Do you agree? If so I will update this PR so it provides the packages `ocis-bin5` and `ocis-bin7`, and I will update the nixos module to remove the default package value of `ocis-bin` (users will have to explicitly choose a ocis-bin package)
