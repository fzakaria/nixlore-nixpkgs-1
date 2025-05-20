From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 12:17:32 +0000
Message-ID: <408902.c2894192751@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894192751
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm saying there is no benefit from prowlarr, jacket and probably also tautulli, to be part of a shared user/group setup, because its files are never directly accessed.

This is different for the other services that deal with media files, that are touched by, for example, a torrent client, a Samba or NFS share, a user that wants to manage these files.

I don't understand the initial motivation to have it run as some specific user/group. I can understand that you may want to relocate its storage somewhere else. Ideally a potential `dataDir` option could just create a bind mount, but that could be too surprising.

Note that `DynamicUser=` also works when a statically allocated user has been passed.

And note that by removing `DynamicUser=` you also silently removed the following hardening options.
- `PrivateTmp=true`
- `RemoveIPC=true`
- `NoNewPrivileges=true`
- `RestrictSUIDSGID=true`
- `ProtectSystem=strict`

cc @isabelroses for the hardening regression, please read up on `DynamicUser=`
