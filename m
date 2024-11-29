From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 17:48:33 +0000
Message-ID: <359873.c2508206265@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#issuecomment-2508206265
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a distributed filesystems engineer, the root cause for this failure you're experiencing almost certainly resides somewhere between your NFS server and its configuration and the mount options on your NFS client. An NFS server, properly mounted, should *absolutely* be able to hold all the permissions that `cp -p` is copying, and doubly so for the Nix store, which is world-readable without making use of the sticky bit or setuid/setgid bits.

In particular, you're likely experiencing a problem caused by attempting to set ownership (chown/chgrp) without having the permissions to do so.
