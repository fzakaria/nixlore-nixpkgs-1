From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 12:30:18 +0000
Message-ID: <278374.rc1501811222@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501808739@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501808739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501811222
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +    qtbase
> +    qtdeclarative
> +    ubports-click
> +    upower
> +  ];
> +
> +  # QML components and schemas the wrapper needs
> +  propagatedBuildInputs = [

For the external plugins like security-privacy, whose schema & QML dependencies are only relevant when their settings pages are included in the wrapping, I figured that propagating them and having the wrapper collect everything in its `buildInputs` for the final wrapping made sense. I started this for the included plugins from the unwrapped main package as well, but forgot to remove the stuff from the wrapper that I had already copy-pasted over.

Do you think this approach makes sense, even extended to the included plugins? Then I'd be in favour of throwing duplicated stuff out of the wrapper instead.
