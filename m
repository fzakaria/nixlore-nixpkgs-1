From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: Fix build by fully vendoring old cryptography version nix files.
Date: Sun, 01 Sep 2024 18:08:42 +0000
Message-ID: <334286.c2323446205@nixpkgs.nixlore.dev>
In-Reply-To: <334286@nixpkgs.nixlore.dev>
References: <334286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2323446205
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to https://github.com/NixOS/nixpkgs/pull/334286#issuecomment-2286193870:

> Or migrate to Ceph 19.1.x, as [Ubuntu and Fedora](https://repology.org/project/ceph/versions) have done it.

Looks like Ubuntu's Upgrade to Ceph 19 screwed multiple users, see https://old.reddit.com/r/ceph/comments/1f2osic/whats_going_on_with_ceph_v19_squid/:

> Ubuntu really did help this mess by putting squid dev releases into 24.04 repos

and

> Well that explains why everything has been failing...
>
> Installed cephadm on ubuntu and bootstrapped but it's on 19.0 it's asked/trying to upgrade to 19.1 and having failures left and right.
>
> How fucked am I? How the hell do I get the right thing installed if the one in the repo is a fake version not meant for use the fuck?

So I'm happy to be conservative here and backport fixes to dependencies of less essential components.
