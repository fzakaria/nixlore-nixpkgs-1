From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Fri, 03 May 2024 18:58:18 +0000
Message-ID: <286140.c2093598086@nixpkgs.nixlore.dev>
In-Reply-To: <286140@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#issuecomment-2093598086
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR seemed to try a smilar thing: #268995 Is there any a big difference that I can't see at first glance?
> 
> The PR got closed because the machine id is considered state and should be kept confidential. Did something change since the old PR got closed?

Seems to try to achieve the same thing, but a "smaller" scope I guess. I don't see why we can set `hostId`, but not be able to set `machineId`, as many of the arguments in the other thread is.

1. It's static, and having static things in your config is bad?
2. It should be unique, and having it in the config might open up to share it across machines?
3. It shouldn't be baked into images, which... It won't be.

There are of course other ways to set this, but all ZFS users are setting `hostId` anyways, and I am somewhat certain, that many are just copying over the example value from the config, which is even worse.

EDIT: But it might make sense to invite @flokli over to discuss it again. 
Also the other PR tried to ensure it was a UUID4, which isn't even generated at boot?
