From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs eval time is increasing too fast
Date: Fri, 23 May 2025 14:34:57 +0000
Message-ID: <320528.c2904635002@nixpkgs.nixlore.dev>
In-Reply-To: <320528@nixpkgs.nixlore.dev>
References: <320528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320528#issuecomment-2904635002
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we have something actionable here. Current `lib.lists.unique` O(n^2) is quite inefficient and is mostly used by `flutter`, which consumes a total of 10% eval time just in `lib.lists.unique` (amplified due to the fact that there are lots of `flutter` version).

(on fef2e4ea93120fddfec88711309f2b529e938a3f)
```
GC_INITIAL_HEAP_SIZE=16g nix-env --query --available --out-path --eval-profiler flamegraph --eval-profiler-frequency 17777 --eval-profile-file /tmp/nix.profile --file ./.
```
**Here's the flamegraph**
![Image](https://github.com/user-attachments/assets/03ef783e-8de7-4e9d-bc0a-300bb8e0835d)

That's something we can trivially make `O(n log n)`, but not for arbitrary types.

EDIT: Someone should probably create a separate issue and make `flutter` maintainers aware of this issue.
