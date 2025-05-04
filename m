From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mne: 1.9.0 -> 1.9.0-unstable-2025-05-01, unbreak
Date: Sun, 04 May 2025 02:27:27 +0000
Message-ID: <403725.c2848918055@nixpkgs.nixlore.dev>
In-Reply-To: <403725@nixpkgs.nixlore.dev>
References: <403725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403725#issuecomment-2848918055
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3.12 fails on:
> 
> ```
> mne> =================================== FAILURES ===================================
> mne> __________________________ test_fine_cal_systems[kit] __________________________

This is expected. See https://github.com/mne-tools/mne-python/pull/13174#issuecomment-2759700731 (reporting the above issue) and https://github.com/mne-tools/mne-python/pull/13174#issuecomment-2763798927
> Often these things crop up due to some change in linalg, like an update to OpenBLAS for example. It changes slightly the results of pseudo-inversion etc. and so some tolerances are too strict. We usually just bump them as long as they aren't way out of range. These all look bumpable to me

We could disable the test and move on.
