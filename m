From: "Vendicated" <Vendicated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vesktop settings missing in vesktop menu
Date: Wed, 15 May 2024 06:47:34 +0000
Message-ID: <310227.c2111709242@nixpkgs.nixlore.dev>
In-Reply-To: <310227@nixpkgs.nixlore.dev>
References: <310227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310227#issuecomment-2111709242
X-GitHub-Login: Vendicated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> whenever Vee feels like bumping the version number (which is fairly arbitrary)

just to provide a little more insight... that's because as you have stated, our updater works on a per commit basis.

we use git commit hashes as version instead of a normal version number. 
we only use versions/tags to push a new update to the chrome web store, because it requires such versions. that's usually either immediately whenever there's a bad breakage, or once a good amount of changes has accumulated. making more frequent tags isn't viable because google usually takes a day or two to approve updates, and while an update is pending you can't open a second one. the version numbers have 0 significance for anything but the chrome extension

proper versioning makes little sense in something like vencord because there are essentially just two versions at any time: up to date and outdated. using anything but latest version is not supported, because as soon as discord pushes an update to something that breaks some feature, we need to push a new update to fix it, and users optimally need this update immediately

vesktop itself is more stable because it is mostly self contained, so it uses proper versioning and using older versions is usually not a big deal

as for the file size... vencord's files total only a few megabytes, so it shouldn't be a big deal to have two copies on your system

personally i am not familiar with how nix handles things, but letting vesktop manage vencord itself would lead to a better user experience, exactly to prevent cases like this. it will never update without the user's consent (e.g. force an update). however, auto update is enabled by default (because most of our users are not that tech savvy so this is the best option for the majority of users as otherwise they don't update and then wonder why things are broken), so you might want to patch that to be disabled by default, it's just this one boolean https://github.com/Vendicated/Vencord/blob/main/src/api/Settings.ts#L80

if you have any questions or need help with something, you can always reach out to me, either here on github or (preferred) by just pinging me on discord. i appreciate that you guys are making vencord & vesktop available on nix, it's pretty cool!
