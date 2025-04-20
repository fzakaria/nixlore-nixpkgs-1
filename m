From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: build with celt only in -full
Date: Sun, 20 Apr 2025 17:06:21 +0000
Message-ID: <399991.c2817257657@nixpkgs.nixlore.dev>
In-Reply-To: <399991@nixpkgs.nixlore.dev>
References: <399991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399991#issuecomment-2817257657
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is extremely hard to verify. If such an app does exist, it can still get its celt support via `ffmpeg-full` if actually needed. Consensus on the ffmpeg IRC was: there are no *known* users. In nixkgs, there is few direct users of celt: mumble (vendors its own celt), jack1 (effectively unused too), baresip (pins its own celt). Mumble and baresip were the two that came up, and both are independent from ffmpeg. Other distros, such as fedora, also do not package their ffmpeg with celt - it is questionable any project making use of ffmpeg could reasonably assume celt to be enabled in the first place.

If by some dumb chance something *does* use celt, it can use it via ffmpeg-full if absolutely necessary. But i am willing to bet quite a bit that is not the case.

Though waiting for maintainer feedback before a merge here would have probably been appropriate...
