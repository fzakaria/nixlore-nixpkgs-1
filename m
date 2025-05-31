From: "matthiasdotsh" <matthiasdotsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kaldi: fix build
Date: Sat, 31 May 2025 14:32:27 +0000
Message-ID: <412663.c2925263404@nixpkgs.nixlore.dev>
In-Reply-To: <412663@nixpkgs.nixlore.dev>
References: <412663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412663#issuecomment-2925263404
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work @vcunat !

I have just built everything locally, and a project using Kaldi works flawlessly with the new version.

For me, the most important aspect is to have a version in nixpkgs that builds successfully, as building Kaldi can take quite a long time depending on the machine otherwise.

Since it seemed in [#410200](https://github.com/NixOS/nixpkgs/pull/410200) that using an older GCC is not favored, I consider this the most pragmatic solution for the time being.

The technically optimal solution would likely be to use the upstream Openfst as described [here](https://github.com/kkm000/openfst/issues/59). However, if I understand correctly, this would require changing the build process from CMake to Make, which at first glance doesn't seem entirely straightforward, and it's questionable whether we would actually gain any real benefit from it.

Therefore, I would suggest using this solution with the patch for now.
