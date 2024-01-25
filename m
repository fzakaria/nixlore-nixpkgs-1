From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Thu, 25 Jan 2024 06:00:00 +0000
Message-ID: <265056.rc1465878014@nixpkgs.nixlore.dev>
In-Reply-To: <265056.rc1461311916@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.rc1461311916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1465878014
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cargoHash = "sha256-5SUVZlrXIPtlu9KBzucZDCp5t5t8Z4/Nfht2Pw5agVI=";
> +
> +  buildInputs = [
> +    libX11
> +    libXi
> +    libXtst
> +    libevdev
> +  ];

Hi, sorry I didn't see this until now. I would definitely be willing to add these changes.

But, I am unsure what the protocol is- am I responsible for testing/patching this package on mac, just for nixpkgs, when the upstream seems uninterested/unable to test for themselves?

Moreover, it seems that [macOS does not have udev rules](https://forums.developer.apple.com/forums/thread/79167), which according to upstream is a [necessary](https://github.com/jersou/mouse-actions?tab=readme-ov-file#requirement-) feature to use the program. 

Given that, and that mac seems to be a throwaway suggestion in the docs, I think this package is probably just designed to work on linux, and if people are satisfied with the packaging for that host, I would be ok calling it done. 

Open to advice!

**Edit:** 
It's more correct to say that macOS has a [very different interface](https://stackoverflow.com/questions/19570495/equivalent-of-dev-input-on-osx) for _input devices_. 

Unless someone comes along with an easy solution to replicate my mouse-actions module for mac's "Human Interface Devices", I would rather not work on full mac support, and consider it unnecessary. It seems like a project in itself.
