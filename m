From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpac: 2.2.1 -> 2.4.0, clear knownVulnerabilities list
Date: Sun, 26 May 2024 16:40:31 +0000
Message-ID: <305402.rc1615262580@nixpkgs.nixlore.dev>
In-Reply-To: <305402.rc1614973981@nixpkgs.nixlore.dev>
References: <305402@nixpkgs.nixlore.dev> <305402.rc1614973981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305402#discussion_r1615262580
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpac/default.nix b/pkgs/applications/video/gpac/default.nix
> @@ -61,60 +38,9 @@ stdenv.mkDerivation rec {
> [...]
> -      "CVE-2023-1448"
> -      "CVE-2023-0866"
>        "CVE-2023-0841"
> -      "CVE-2023-0819"
> -      "CVE-2023-0818"
> -      "CVE-2023-0817"
> +      "CVE-2024-24265"
> +      "CVE-2024-24266"

I contacted the GPAC developers. According to them, CVE-2023-0841 and CVE-2024-24267 should have been fixed in 2.4.0:

> Hi,
> 
> I made tests with ASAN on the latest GPAC:
> 
> > [CVE-2023-0841][1]: The NVD entry links to a [PoC][2]. [All of the bugs
> > reported by this user have been fixed][3], but it's not clear if this
> > specific bug is included. It looks like the [Debian][4] and [Gentoo][5]
> > maintainers came to a similar conclusion.
> 
> ```
> $ LD_LIBRARY_PATH=$PWD/bin/gcc bin/gcc/MP4Box -info mp3_dmx_process_poc3
> [MP3Dmx] truncated frame of size 96 (remains 16)
> Import probing results for mp3_dmx_process_poc3:
> File has 1 tracks
> - Track 1 type: Audio - Codec MPEG-1 Audio Layer 1
>         SampleRate 48000 - 2 channels
> 
> For more details, use `gpac -i mp3_dmx_process_poc3
> inspect[:deep][:analyze=on|bs]`
> 
> => CLEAN
> ```
> 
> > [CVE-2024-24265][6]: The NVD entry links to [this report][7], but I don't
> > I don't know enough about GPAC to determine if this was fixed upstream.
> 
> This would be a memory leak with no POC. Do memory leaks really get CVEs?
> 
> Anyway I was not able to reproduce. What's the expected behaviour here?
> 
> > [CVE-2024-24266][8]: The NVD entry links to [this report][9], but I don't
> > know enough about GPAC to determine if this was fixed upstream.
> 
> Same reporter, no POC. I see that one of our contributors asked for POC to
> no avail:https://github.com/gpac/gpac/issues/2767
> 
> > [CVE-2024-24267][10]: I think this is [gpac/gpac#2571][11]. This wasn't
> > linked in the NVD entry, but it seems to match [the linked report][12].
> 
> It indeed seems to be the same issue, that was solved.
> 
> Let me know how to progress on this.
> 
> Thanks,
> 
> Romain

[1]:  https://nvd.nist.gov/vuln/detail/CVE-2023-0841
[2]:  https://github.com/qianshuidewajueji/poc/blob/main/gpac/mp3_dmx_process_poc3
[3]:  https://github.com/gpac/gpac/issues?q=+qianshuidewajueji
[4]:  https://security-tracker.debian.org/tracker/CVE-2023-0841
[5]:  https://bugs.gentoo.org/show_bug.cgi?id=CVE-2023-23145#c2
[6]:  https://nvd.nist.gov/vuln/detail/CVE-2024-24265
[7]:  https://github.com/yinluming13579/gpac_defects/blob/main/gpac_1.md
[8]:  https://nvd.nist.gov/vuln/detail/CVE-2024-24266
[9]:  https://github.com/yinluming13579/gpac_defects/blob/main/gpac_2.md
[10]: https://nvd.nist.gov/vuln/detail/CVE-2024-24267
[11]: https://github.com/gpac/gpac/issues/2571
[12]: https://github.com/yinluming13579/gpac_defects/blob/main/gpac_3.md

So it should be safe to remove them from `knownVulnerabilities`.
