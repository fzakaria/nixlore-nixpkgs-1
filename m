From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordic: make sddm a separate output
Date: Sat, 28 Oct 2023 23:19:58 +0000
Message-ID: <263855.c1783940933@nixpkgs.nixlore.dev>
In-Reply-To: <263855@nixpkgs.nixlore.dev>
References: <263855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263855#issuecomment-1783940933
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's more like a usability thing, people shouldn't have issues about enabling the module and having also to add that specific output to environment.systemPackages

One sets the sddm theme with a configuration option: [`services.xserver.displayManager.sddm.theme`](https://nixos.org/manual/nixos/stable/options#opt-services.xserver.displayManager.sddm.theme)

It may be more interesting to have an aditional option `services.xserver.displayManager.sddm.themePackage` to install the package containing the desired theme.

Usually there is no need to install several sddm themes, because only one is used in the module configuration.

That way both the theme and theme package to be used for sddm could be set in the same portion of the configuration that enables the sddm module.

Like it is already done for many modules. Some examples are greeters for lightdm.
