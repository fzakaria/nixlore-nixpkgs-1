From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OrganicMaps shows only black screen
Date: Thu, 01 Aug 2024 07:26:33 +0000
Message-ID: <331344.c2262241627@nixpkgs.nixlore.dev>
In-Reply-To: <331344@nixpkgs.nixlore.dev>
References: <331344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331344#issuecomment-2262241627
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the organic-maps has been broken by the [update to Qt 6.7](https://github.com/NixOS/nixpkgs/commit/2c35581d1df90df767241f03236b9790b0dfa6ae).
In Nixpkgs we only keep a single Qt version per minor release and organic-maps doesn't build against Qt 5 anymore, so it's up to upstream to [fix it](https://github.com/organicmaps/organicmaps/issues/7838).

Until then you can install an older version. Note there is a very narrow window where organic-maps was actually working in Nixpkgs because before it was broken by https://github.com/organicmaps/organicmaps/pull/5823, which was fixed in https://github.com/organicmaps/organicmaps/pull/7485 but soon later Qt 6.7 rolled in.

For example, this [build](https://hydra.nixos.org/build/255650264) is working. You can install it as follows:
```
$ nix-env -i /nix/store/1fgqik698pqg2pq756zqqfbi8xaak3i1-organicmaps-2024.03.31-8 --option binary-caches https://cache.nixos.org
```
