From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Wed, 29 Apr 2026 20:25:21 +0000
Message-ID: <293135.c4347271797@nixpkgs.nixlore.dev>
In-Reply-To: <293135@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#issuecomment-4347271797
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your initial assessment that this isn't really an idiomatic python package. The output is effecitvely the same as zfs userspace, with a python site-packages included.

Does this need to match the exact version of zfs that is running on the system? Some possible paths:

- Don't use the zfs package at all. Re-declare the src in a python package just for pyzfs. If version mismatches are ok, this is maybe the best option.
- Embed a standalone python package inside the zfs package, maybe in passthru.pyzfs or something. It can then be a `buildPythonPackage` but can be passed the src, etc.
