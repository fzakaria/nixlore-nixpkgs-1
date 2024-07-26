From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig4: 4.0.2 -> 4.2.1
Date: Fri, 26 Jul 2024 16:15:50 +0000
Message-ID: <277049.c2253080701@nixpkgs.nixlore.dev>
In-Reply-To: <277049@nixpkgs.nixlore.dev>
References: <277049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277049#issuecomment-2253080701
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mind having another look at this, @siraben, @quantenzitrone, @wegank, @SomeoneSerge?

Checking the failed linux builds the following packages also fail on a recent commit (d3cb976fd6f25afe144b36abd861806038586799) on master and are likely unrelated to the changes proposed in this PR:
* grap
* openroad
* whisper-ctranslate2, whisper-ctranslate2.dist fail due to strictly requiring gpytorch 0.11, yet only 0.12 is available in nixpkgs, see #328732 for details

The build failure of faiss is known (see https://github.com/facebookresearch/faiss/issues/3239), related to the changes in this PR, and addressed by 3cdf3ed491bfbc66891d0451dcbceb9b06206774 also included in this PR.

The other failures are very likely failures related to the faiss build-failure as they seem to have faiss as a dependency.
