From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unstable fixed derviation in bazel projects (w/ bzlmod)
Date: Sun, 29 Dec 2024 17:09:27 +0000
Message-ID: <369091.c2564784751@nixpkgs.nixlore.dev>
In-Reply-To: <369091@nixpkgs.nixlore.dev>
References: <369091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369091#issuecomment-2564784751
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newer bazels often have a `~` in their path, e.g. `external/bazel_skylib~` (on bazel 7), sometimes with version numbers (`external/bazel_skylib~1.7.1` ... on bazel 6). The tilde becomes a `+` in bazel 8 from what I have seen.
The old `WORKSPACE` file unpacked archives didn't have these additional characters. Maybe these are not captured in the remove call ?

Having said that, the local_config* files don't seem to have these additional tilde/plus characters:
```
local_config_platform  bazel-out/../../../external/local_config_platform
local_config_sh  bazel-out/../../../external/local_config_sh
local_jdk  bazel-out/../../../external/local_jdk
```

mmh.

(FYI, a good way to inspect the workspace is to use `bant workspace` in a bazel project)
