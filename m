From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: can't open trash:///
Date: Fri, 30 May 2025 11:41:55 +0000
Message-ID: <412131.c2922164034@nixpkgs.nixlore.dev>
In-Reply-To: <412131@nixpkgs.nixlore.dev>
References: <412131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412131#issuecomment-2922164034
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh my f**king god, I've been in the process of setting up a btrfs subvol based homedir separation solution thing because I thought the reason my gvfs wasn't working on Xfce was because I booted into my separate KDE specialisation for testing (as in, something KDE touched something Xfce and it no worky because of that)... just so happened to be around the same time I upgraded to 25.05, and now you're telling me it's borked for everybody...

Nuked my entire /home over this at least once lol (don't worry no actual data loss happened, and was on a separate "testing" machine anyway)

---

As mentioned, this is with Xfce instead of GNOME, so might open a separate issue for this (but cause probably identical). Logging out and back in again won't fix anything, but I'm on SDDM (system config [here](https://gitlab.com/generic-internet-user/nixos-config) if anybody needs to see it), others in here are on GDM. `$GIO_EXTRA_MODULES` looks like this:
```
$ nix-info --host-os -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen1, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`

$ echo $GIO_EXTRA_MODULES 
/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/7xzw1ykyc4fpy9p9pfdfzxmm4zhiv3da-xfconf-4.20.0/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules:/nix/store/0rq9g4rvssd2ldp9x854h49fn0gb2l43-dconf-0.40.0-lib/lib/gio/modules
```

A lot more stuff (but looks like it's the same two things over and over again) but most notably gvfs isn't there, exporting it manually doesn't make it work though. I have [this](https://gitlab.com/generic-internet-user/nixos-config/-/commit/91a40b7016591e9a178005ac01e015b2a0e51951) in my config and it's been there for quite a while now (just reverted a commit I had just made to remove it because I did so before I stumbled across this issue):

```
        # GVfs
        services.gvfs = {
          enable = true;
          package = lib.mkForce pkgs.gnome.gvfs;
        };
```
