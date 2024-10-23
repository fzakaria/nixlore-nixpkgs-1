From: "aymanbagabas" <aymanbagabas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 20:20:12 +0000
Message-ID: <350715.c2433360301@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715#issuecomment-2433360301
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Prowlarr isn't _expected_ to share its files with any other services, I think `DynamicUser` is the right solution for ~99.9% of users. I would recommend you take care of this configuration quirk in your system configuration instead.

Yes, it's not expected to share files with other services, and that's not my use case. I'm running NixOS in a VM and storing services data in a separate volume so that it's easier to spin up a new VM, attach my data volume, and apply my NixOS config to get _exactly_ the same environment. Using `DynamicUser` will create Prowlarr database and files using the dynamic user permissions, right?

> There's a systemd issue for your use case: [systemd/systemd#25097](https://github.com/systemd/systemd/issues/25097). Also you may consider mounting `/var/lib` separately.

I thought about mounting `/var/lib` but then I get everything under `/var/lib` in my separate volume. I only want specific service data so that I can simply backup the whole volume regularly.
