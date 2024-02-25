From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lomiri.lomiri-system-settings{,-unwrapped,-security-privacy}: init at 1.0.2
Date: Sun, 25 Feb 2024 12:52:02 +0000
Message-ID: <278374.rc1501815020@nixpkgs.nixlore.dev>
In-Reply-To: <278374.rc1501804974@nixpkgs.nixlore.dev>
References: <278374@nixpkgs.nixlore.dev> <278374.rc1501804974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278374#discussion_r1501815020
X-GitHub-Login: wineee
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

1.  The possible impact is that the `Source` provided by https://search.nixos.org/packages will point to unwrapped files since they share `meta.position`.  this is the case with `mate.mate-settings-daemon` and `wayfire`
2.  copy-pasting is for the convenience of reading. You can know the description at a glance without looking at another file.
