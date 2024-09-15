From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Restic_service_doesn=E2=80=99t_use_security_wrapper_binary?=
Date: Sun, 15 Sep 2024 19:11:15 +0000
Message-ID: <341999.c2351751714@nixpkgs.nixlore.dev>
In-Reply-To: <341999@nixpkgs.nixlore.dev>
References: <341999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341999#issuecomment-2351751714
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey :wave: 
I am not the maintainer of the restic module but I can still try to answer your question. Looking at the code, you can see that you _can_ specify the user that is used by the service unit:

https://github.com/NixOS/nixpkgs/blob/8f7492cce28977fbf8bd12c72af08b1f6c7c3e49/nixos/modules/services/backup/restic.nix#L153-L160

I do not think the wiki is a good resource in this instance. If you are using the `restic` NixOS module, then there is no need to create a security wrapper, IMO.
For me, it also makes sense to run a backup service as `root` since it should be able to read _all_ files that are defined in the backup directory and not (potentially) silently skipping over files that were created by a different user. This is especially common when backing up directories from other users.

But nothing stops you from creating a `backup` user/group and using that in the service; so I do not really see anything that should be changed in NixOS module in that regard.

One thing that could be improved is that the service could _only_ see files that are defined in the module config but then we have the issue of handling the `exclude` options of restic correctly, i.e. it won't be a trivial implementation.
