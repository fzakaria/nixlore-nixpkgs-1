From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 12:56:30 +0000
Message-ID: <278374.rc1501815872@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501804974@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501804974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501815872
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
> @@ -0,0 +1,77 @@
> [...]
> +    )
> +  '';
> +
> +  passthru.tests.standalone = nixosTests.lomiri-system-settings;
> +
> +  meta = {
> +    description = "${lomiri-system-settings-unwrapped.meta.description} (wrapped)";
> +    inherit (lomiri-system-settings-unwrapped.meta) homepage changelog license mainProgram maintainers platforms;

1: That's what I was worried about, having had such issues with some derivations. But:
```
nix-repl> lomiri.lomiri-system-settings-unwrapped.meta.position
"/home/puna/Development/nixpkgs/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix:242"

nix-repl> lomiri.lomiri-system-settings.meta.position           
"/home/puna/Development/nixpkgs/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix:74"
```
Looks fine to me?

2: Ehh… I guess.
