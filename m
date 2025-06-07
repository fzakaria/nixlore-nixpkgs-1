From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.3.5 -> 4.3.6
Date: Sat, 07 Jun 2025 13:25:36 +0000
Message-ID: <405880.c2952490598@nixpkgs.nixlore.dev>
In-Reply-To: <405880@nixpkgs.nixlore.dev>
References: <405880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405880#issuecomment-2952490598
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So when the user upgrades from 24.11 to 25.05, they'll get a eval error, saying "there's breaking changes in NetBox, look at the release notes, do what you have to do, then edit your NixOS config to say that you've done your pre-upgrade tasks."

I see. In this case, there should be one version specific netbox attribute - and the older version should fail with an error. But right now, we have `netbox_4_1` and `netbox_4_2`. And plugins might only support one of them, so you might will run into odd errors. `netbox_4_1` should have been removed at the same time that `netbox_4_2` was added.
