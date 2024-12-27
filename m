From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg-full crashes due to illegal instruction on x86_64 CPU without avx
Date: Fri, 27 Dec 2024 01:50:27 +0000
Message-ID: <368440.c2563227379@nixpkgs.nixlore.dev>
In-Reply-To: <368440@nixpkgs.nixlore.dev>
References: <368440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368440#issuecomment-2563227379
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed the last comment as I was typing my own, though I believe my comment highlights another issue in its own right. Again, IMO requiring AVX is fine, AVX predates AVX-512 by at least 6 years. AVX-512 is IMO unreasonable, if it's unrelated then a new issue should be made to fix that.

Though back to this issue, lcevcdec seems to have some code that attempts to check cpuinfo:

https://github.com/v-novaltd/LCEVCdec/blob/364ae4f11bc6573809b749056104b32109c517d7/src/core/decoder/src/common/simd.c#L53

Surprised it's running that codepath in this case, unless I'm missing something?
