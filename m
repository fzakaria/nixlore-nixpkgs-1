From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux kernel: prefer zstd where possible
Date: Wed, 11 Mar 2026 06:11:34 +0000
Message-ID: <302300.c4036762855@nixpkgs.nixlore.dev>
In-Reply-To: <302300@nixpkgs.nixlore.dev>
References: <302300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302300#issuecomment-4036762855
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aviallon

> ...I guess lzo-rle is the default because zstd is not built by default.

zstd was previously built by default, and it has long been possible to manually select it for zram. The upstream kernel default, however, remains **lzo-rle**.

What this change does is alter the kernel's default behavior by modifying `CONFIG_ZRAM_DEF_COMP`. After the zram module is inserted, the default compression algorithm becomes `zstd` instead of the upstream default.

For example from an upstream kernel:

```
cat /sys/block/zram0/comp_algorithm
[lzo-rle] lzo lz4 lz4hc zstd deflate 842
```

The algorithm shown in brackets is the selected algo - on a vailla kernel it would be [lzo-rle].  If manually loading the module on a NixOS kernel it now shows [zstd].

From what I can tell, other distributions that prefer a different algorithm do not generally change `CONFIG_ZRAM_DEF_COMP` in the kernel configuration. Instead, they override the compressor in userspace (for example via `zram-generator`).

That distinction matters here: this change is not a userspace policy choice, but a change to the kernel default itself. As a result, it creates a downstream divergence from upstream kernel behavior.

> imho it makes very little sense to leave it at default

If the upstream default should change, the appropriate place to discuss that would likely be the Linux kernel mailing list.

> as lz4 is strictly better for it, and zstd brings very measurable compression improvements (at some CPU cost)

My main concern here is less about the specific algorithm choice and more about *where* this kind of change should be made. `CONFIG_ZRAM_DEF_COMP` controls a kernel performance default. In general, NixOS tries to avoid diverging from upstream kernel performance tunables unless there is a very strong reason.

If there is broad agreement that a different compressor (for example `lz4` or `zstd`) should be the default for zram, the appropriate path would be to propose that change upstream to the Linux kernel so that all distributions benefit from it and the decision is backed by kernel‑level benchmarking and review.

Part of my motivation for raising this is that `zstd` may actually be a poor default for many systems that rely on zram, particularly lower-power or memory-constrained machines where CPU overhead matters. Some community benchmarks have explored these trade-offs (for example: [https://www.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/](https://www.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/)). That data is not perfect—those tests do not appear to use real kernel memory pages as input and therefore are not fully representative of zram workloads—but it does illustrate that the choice of default compressor is workload- and hardware-dependent.

For reference, `lzo-rle` is the upstream default compression algorithm used by zram (documented in the Linux kernel zram documentation: [https://docs.kernel.org/admin-guide/blockdev/zram.html](https://docs.kernel.org/admin-guide/blockdev/zram.html)). The algorithm was introduced and selected upstream because it provides a good balance of **low latency, high throughput, and reasonable compression ratio** for small memory-page sized inputs, which are the units zram compresses.

Given that NixOS typically avoids changing upstream kernel performance defaults, I believe reverting to the upstream default would be the more consistent approach here.


I will open a separate issue.
Thank you,
Scott
