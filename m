From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: The Dark Mod
Date: Thu, 26 Sep 2024 03:21:08 +0000
Message-ID: <300213.c2375774506@nixpkgs.nixlore.dev>
In-Reply-To: <300213@nixpkgs.nixlore.dev>
References: <300213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300213#issuecomment-2375774506
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried packaging this before myself (since this is actually a fantastic game). I believe I did run into some compilation issues myself (that `glprogs` error definitely sounds familiar), however that wasn't really the biggest issue.

The biggest problem I ran into was how the project distributed updates. The recommended way to get the game from the devs (both on Windows and Linux), is to grab the installer. The installer will effectively fetch all the game's resources and (I believe) will also fetch the latest binaries.

So ideally, we would just do the following:
* Skip compiling the installer, and only ship a build of the main executable of a certain version.
* Either ship the resources as part of a package or let the user acquire the resources themselves.

However, the last part is definitely where I ran into some serious issue. From what I can tell, the TDM team seems to ship the game's resources over some sort of self-invented protocol. The idea was, from what I can tell, to provide some sort of diffing method so you don't have to redownload the entire game, but rather only receive the files (or diffs of the files) that have changed between updates.

I wasn't super clear to me how you would just, you know, download the resources in a zip or something. It could be that I was missing something, but I believe this was the last part I was stuck on.

Some additional info:
1. [Info on how to host TDM's content](https://wiki.thedarkmod.com/index.php?title=Hosting_The_Dark_Mod)
2. [Info on the installer and the zipsync protocol](https://wiki.thedarkmod.com/index.php?title=Tdm_installer_and_zipsync)
3. [Standalone implementation of the zipsync protol with CLI tool](https://github.com/stgatilov/zipsync)

Another idea I had was the following: the package we provide in nixpkgs could be the game's binary, as well as a custom script that uses this standalone zipsync tool. The script that launched TDM itself can then do some basic checks before launching, including checking if the proper content has been downloaded, and inform the user (via zenity or yad or whatever) that they need to take action (for example by launching the custom update script). We'd still need to provide some mechanism there to make sure the content corresponds with the correct release version of TDM of course.

I also thought about modifying the TDM installer in some way, but I'm not a C++ dev and lacked the skills to make any real progress there.

Sorry for the lack of brevity.
