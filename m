From: "CyberReaper00" <CyberReaper00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/chromium: Out of Date Documentation
Date: Thu, 31 Jul 2025 17:20:02 +0000
Message-ID: <423124.c3140764939@nixpkgs.nixlore.dev>
In-Reply-To: <423124@nixpkgs.nixlore.dev>
References: <423124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423124#issuecomment-3140764939
X-GitHub-Login: CyberReaper00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sorry for the late reply, but I can see what your saying there

to reply to your confusion
> I am confused. The current links redirect to your proposed links. They aren't incorrect and work just fine.

the links i provided are the actual links that the redirects are pointing to, in the case of the first two replacements i just wanted the actual links to be in the manual instead of the previous links that were being used, that is all, i guess that can be left as is since the redirects are working

in this case however
> If anything, we could add https://www.chromium.org/developers/design-documents/first-run-customizations/ as link but /shrug

what i wanted to be placed was the entire list of options that can be changed by the user for their browser and google does not list the entire comprehensive list anywhere on the internet and you have to go to the source code itself to see everything, 99% of people wont need that list but i would still like everyone to know where it is if they ever need to go see that if the setting they are looking for exists at all and if it does then what options do they have to tinker with

in the case of the outdated replacements i provided, that is on me, i didnt really check how old they were and didnt consider the fact that those might be just as useless as the original provided link, so i did go and get the proper current list that is available in the source code repo which turns out to be this
https://chromium.googlesource.com/chromium/src/+/refs/tags/138.0.7204.189/chrome/common/pref_names.h

but with that said i now realize that the list would have to be consistently updated if it ever were to be implemented into any official documentation as reference

now that i have actually thought about it, the "proper" method would have to be a compromise to have something that is somewhat up-to-date and in that sense i propose the following

replacement:
```
basic info: https://www.chromium.org/developers/design-documents/first-run-customizations/
v138 info: https://chromium.googlesource.com/chromium/src/+/refs/tags/138.0.7204.189/chrome/common/pref_names.h
info for further versions: https://chromium.googlesource.com/chromium/src/+/refs/tags/<version-number>/chrome/common/pref_names.h
```
i know that it isnt the standard nixos way to add ref links but in the case for such a complicated and constantly updating project i am hoping that this exception can be made
