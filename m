From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fileSystems: add enable option
Date: Thu, 18 Apr 2024 19:15:56 +0000
Message-ID: <301915.c2065014143@nixpkgs.nixlore.dev>
In-Reply-To: <301915@nixpkgs.nixlore.dev>
References: <301915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301915#issuecomment-2065014143
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco

> That said, I'm hesitant about this because I don't particularly see the use case or motivation. Most modules with and enable option require the user to explicitly set it to true for the thing to work. There are exceptions to this, but that's not particularly common and it's usually for good reason.

Here's my use case:

I want to create some nspawn containers with NixOS on the guest (but without sharing /nix so that the guest is fully autonomous).

The issue is that the guest NixOS will try and fail to mount `/dev`, `/dev/pts`, `/dev/shm` and `/run`, which is ok because they are already mounted by the host when preparing the container.

So I want to disable them in `boot.specialFilesystems`, but that's currently impossible without overriding everything, including useful entries like `/run/key` and `/run/wrappers`.

I need something like `environment.etc.<name>.enable` to disable them without removing everything.
