From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Fri, 23 May 2025 06:40:53 +0000
Message-ID: <403064.c2903425493@nixpkgs.nixlore.dev>
In-Reply-To: <403064@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#issuecomment-2903425493
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated the branch

* backward-rebased onto [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/commit/2795c506fe8fb7b03c36ccb51f75b6df0ab2553f) -- this avoids a lot of package rebuilds when testing
* squashed [@philiptaron's commit](https://github.com/NixOS/nixpkgs/pull/403064/commits/a5cd70c1a332c63a48858e72aa6b5912416fef34) into the package and module commit
* added the [idea of a second packages argument](https://github.com/NixOS/nixpkgs/pull/403064#discussion_r2103111989)

Some remarks on the code:

* In contrast to [@philiptaron's commit](https://github.com/NixOS/nixpkgs/pull/403064/commits/a5cd70c1a332c63a48858e72aa6b5912416fef34), I have rearranged the `linuxGetDependencies` function as to avoid the `let .. in`.
* I renamed the `extraPkgs` to `targetPkgsFixed` to stick to the original name `targetPkgs` of the `buildFHSEnv` mechanism.

I hope this is OK.

After backporting the pull request locally onto [current `nixos-24.11`](https://github.com/NixOS/nixpkgs/commit/2baa12ff69913392faf0ace833bc54bba297ea95), I tested some of these items in Plasma5/X11/Pulseaudio (unchecked means "not tested"):

- [x] sidebar loads (albeit empty on my installation, cf. https://github.com/NixOS/nixpkgs/issues/344931 )
- [x] audio is "detected" by zoom: microphone VU-meter shows amplitude (not tested in VirtualBox)
- [x] audio is produced: "Test speaker" generates audible ting-a-ling (not tested in VirtualBox)
- [ ] other participant's audio in video conference is audible (not tested in VirtualBox)
- [ ] other participants can hear me
- [x] sending camera picture in video conference works
- [ ] participant's camera video is received in video conference
- [x] screen sharing sends screen to other participants
- [ ] participant's shared screen is displayed
- [x] "Participants" dialog box is shown (cf. https://github.com/NixOS/nixpkgs/issues/116355 )
- [x] reading team chat messages works as expected
- [x] settings dialog is shown/useable
- [x] SSO works: Zoom starts Firefox, then Firefox calls back to Zoom after login, as usual
- [ ] writing team chat messages
- [ ] sidebar shows content
- [ ] Pipewire
- [ ] Wayland
- [ ] xdg-desktop-portal (cf. https://github.com/NixOS/nixpkgs/issues/359533 )
- [ ] Darwin

> I pushed to your branch because I thought it was the lowest impact way of collaborating together, and because (as a committer) I had the rights to do so.

That's very much OK -- I'm just not used to that and therefore careful.

> My one request is to add Co-authored-by as commits get squashed together.

Thanks for that hint.  I have to admit I wouldn't have thought about that, without any ill-meaning.  And please have a look at the credits in the commit message and tell me if something is not OK.

Note: Zoom released a new version.  A superficial test caused problems (the settings dialog won't show up).  I will investigate and maybe open a separate PR for the update.  *sigh*
