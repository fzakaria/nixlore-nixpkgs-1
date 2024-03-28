From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Thu, 28 Mar 2024 23:05:46 +0000
Message-ID: <282912.c2026289326@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-2026289326
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gmemstr Turns out its not healthchecks thats failing to build here, but django_5 which is seemingly broken on master. That there are no other consumers of django_5 in-tree on master yet might explain how this slipped through the cracks.
See https://github.com/NixOS/nixpkgs/pull/299861 

> I'd love to understand what happened here (EDIT: and I'd like to, so I can be a better reviewer going forward).

@n8henrie How are you testing this PR? Are you picking the commits or code into your own nixpkgs checkout? If so, you might base it off a version without a broken django (i.e. your django is != 5.0.3). You should be able to reproduce the borg failure if you clone my branch at https://github.com/phaer/nixpkgs/tree/healthchecks-update
