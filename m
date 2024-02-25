From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 12:01:06 +0000
Message-ID: <278374.rc1501805779@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501804974@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501804974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501805779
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

Hmm, I was sure that would break `meta.position` but it seems that it works fine.

Any reason to not use `description = "${lomiri-system-settings-unwrapped.meta.description} (wrapped)";`? Would seem better to me than copy-pasting.
