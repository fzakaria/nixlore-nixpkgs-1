From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Tue, 23 Jul 2024 10:12:42 +0000
Message-ID: <328890.c2244804188@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2244804188
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think concerning the possibility to abuse CAP_DAC_OVERRIDE, we're on the same page. I absolutely agree that giving the user service those capabilities means it could exploit the unrestricted access to do more or less what it wants. The benefit of CAP_DAC_OVERRIDE is over `setuid root` is, as far as I understand, that (as long as espanso does as promised and surrenders the capabilities when no longer required) dependencies pulled in by espanso (which might get compromised at some point) that are used later have only restricted access.

> […] From what I understand, setting these capabilities in effect gives this service the ability to capture and modify all content on the device -- including those same keystrokes, so I don't think it makes a difference. […]

The difference that I see is that on a multi-user system, the system service would still be running in the background even for users that do not use espanso. As a user service, it is a true opt-in and a user not knowing espanso would not have to wonder whether espanso (or any of its dependencies) is trustworthy enough to have it listing on keystrokes. Even if a user knows and wants to use espanso, they might not want to have it running as a service but decide to run it when needed via `espanso service start --unmanaged`.

> Other ideas perhaps worth looking into (you may have already done this): the CapabilityBoundingSet systemd option seems to be how a few other packages have set CAP_DAC_OVERRIDE: […]

I indeed stumbled over these but decided against them since I still think running this as a user service is more desirable. But I agree that if one wants to run espanso as a system service, this is the way to go.

About your concerns wrt multiple user-level installs: If espanso is run as a user service by systemd, that should be fine (`espanso service register` also [relies on user-level systemd service](https://github.com/espanso/espanso/blob/b421bcf73fa13506938d62425459d6c16c6a8d0a/espanso/src/cli/service/linux.rs#L52-L65)). But I'm also not sure how that can be handled if it is run as a true system service, I'm not really familiar with the `%i`-style replacements.

---

I guess one could also completely decouple the `services.espanso` module from the `programs.espanso` module of my PR. So the `services.espanso` module would still use the original package. And users could manually enable `programs.enableCapDacOverride` to make available a version of the package with the capabilities enabled. This still leaves the question whether the maintenance of the extra code in the package is worth it to allow the option to build capability-enabled variant. However, note that the definition and injection of the wrapper lib is comparatively independent of the rest of the derivation.

Anyway, I totally get it if you think the maintenance burden of this might be too large to justify the possibility of running espanso manually or as a pure user-level service. I'd still try to polish this a little bit (feedback is welcome!) in case someone else wants to use this in their own nixpkgs fork.
