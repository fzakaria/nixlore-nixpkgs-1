From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: disable `authorizedKeysInHomedir` by default
Date: Tue, 28 May 2024 21:47:48 +0000
Message-ID: <309025.c2136163103@nixpkgs.nixlore.dev>
In-Reply-To: <309025@nixpkgs.nixlore.dev>
References: <309025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309025#issuecomment-2136163103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think that we can ever change this default without causing major breakages and potentially causing tremendous damage. Even if we announce this in all places, we probably do not reach enough people that absolutely need to know this and lock them out of there machines. There is also a scenario where people might need to physically remove the root disk from there server after this change, to allow logging back in:
- no user password is set/allowed to log in
- boot parameter cannot be edited
- the generation before this got already garbage collected
- the only ssh key is in their home directory
