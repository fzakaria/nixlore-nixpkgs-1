From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix python build
Date: Tue, 31 Dec 2024 13:26:02 +0000
Message-ID: <369622.c2566454379@nixpkgs.nixlore.dev>
In-Reply-To: <369622@nixpkgs.nixlore.dev>
References: <369622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369622#issuecomment-2566454379
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `trustme` is only needed indirectly through, like, tests for CherryPy or something. We shouldn’t continue to fork the entire Python cryptography ecosystem for Ceph when we can just put an override in Ceph to disable the tests for whatever package is bringing it in. (Sorry, it’s been a while and I don’t remember the exact package that looked like it needed messing with.)

The C++ failures could be GCC 14‐related, maybe. There might be upstream patches to pull down.
