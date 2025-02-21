From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ffmpeg: fix segfault using libx265
Date: Fri, 21 Feb 2025 06:46:51 +0000
Message-ID: <383233.c2673618704@nixpkgs.nixlore.dev>
In-Reply-To: <383233@nixpkgs.nixlore.dev>
References: <383233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383233#issuecomment-2673618704
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu: Thanks for all the feedback!

I'll fix the guidelines issues, but first I'd like some input on a different (maybe better?) way to fix this vulnerability...

First, note that Debian is not vulnerable, because it [applies the patch already](https://sources.debian.org/src/ffmpeg/7:7.1-3/debian/patches/0007-avcodec-libx265-unbreak-build-for-X265_BUILD-213.patch/) along with [several other backported security patches](https://udd.debian.org/patches.cgi?src=ffmpeg&version=7%3A7.1-3) that Nixpkgs doesn't have.

All of these backported Debian patches are included in the ffmpeg repository in [release/7.1](https://git.ffmpeg.org/ffmpeg.git)  (along with [many](https://git.ffmpeg.org/gitweb/ffmpeg.git/shortlog/refs/heads/release/7.1), [many](https://git.ffmpeg.org/gitweb/ffmpeg.git/shortlog/refs/heads/release/7.1?pg=1) other backported patches) .

So, would it perhaps be better for Nixpkgs to use `release/7.1` (with backported patches) instead of `n7.1` (without any patches)? This seems more practical than applying every patch individually...

Similarly, `n4.4.5` can be replaced by `release/4.4` and `n6.1.2` by `release/6.1`. Many patches are apparently being backported, as both have been updated in the past two weeks. But several CVEs are not backported (e.g., [CVE-2024-31582](https://nvd.nist.gov/vuln/detail/CVE-2024-31582) is included in Nixpkgs but missing from `release/6.1`). So, maybe it is better than nothing to apply the backported patches and the known CVEs, but it seems that the v4 and v6 branches should probably be deprecated...

Any thoughts?
