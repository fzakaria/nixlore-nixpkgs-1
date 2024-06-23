From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: License of `ibmcloud-cli`
Date: Sun, 23 Jun 2024 17:03:00 +0000
Message-ID: <321992.c2185155903@nixpkgs.nixlore.dev>
In-Reply-To: <321992@nixpkgs.nixlore.dev>
References: <321992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321992#issuecomment-2185155903
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the [bug report template](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+bug&projects=&template=bug_report.md&title=) next time, which would've included pinging the actual maintainer of this package for them to look at this and voice their opinion (CC @emilytrau). As it stands, this is just shouting into the void.

---

In my (not maintainer of this package) opinion:

> To my understanding, since there is no source provided, it is the binaries themselves that are licensed under Apache 2, and not the source.

Correct. As far as the license text is concerned, I can't see any requirement for the Source to be provided when distributing the software in Object format, only for the license text to be included and any modified-from-the-original files to be appropriately marked.

> I doubt that personally I would consider this "free software", but at the very least, it is different from what my expectation would be for software licensed as Apache 2, since it is clearly not open source.

ASL-2.0, from my understanding, is a [Free](https://en.wikipedia.org/wiki/Free-software_license) software license, not an [Open-Source](https://en.wikipedia.org/wiki/Open-source_license) one. So this expectation just seems wrong.

> I suggest it would be marked somehow differently with regards to the license. Probably marked unfree as well, though it's not absolutely clear to me if it is indeed so.

It is already marked in a way:

https://github.com/NixOS/nixpkgs/blob/dd457de7e08c6d06789b1f5b88fc9327f4d96309/pkgs/tools/admin/ibmcloud-cli/default.nix#L54

Which means that the package contains binary code that wasn't built from source during the build process. Which, at face value, appropriately describes this situation.

Something maybe worth looking into further is what the first response from the discourse thread points out:

> The tarball contains the following license text:
> 
> ```
> LICENSE INFORMATION
> 
> The Programs listed below are licensed under the following License Information terms and conditions in addition to the Program license terms previously agreed to by Client and IBM. If Client does not have previously agreed to license terms in effect for the Program, the International License Agreement for Non-Warranted Programs (Z125-5589-05) applies.
> 
> Program Name (Program Number):
> IBM Cloud Command Line Interface (Tool)
> 
> The following standard terms apply to Licensee's use of the Program.
> 
> Prohibited Uses
> 
> Licensee may not use or authorize others to use the Program if failure of the Program could lead to death, bodily injury, or property or environmental damage.
> 
> L/N:  L-JJYU-BDAD79
> D/N:  L-JJYU-BDAD79
> P/N:  L-JJYU-BDAD79
> ```
