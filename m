From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 14:47:33 +0000
Message-ID: <347605.rc1795608217@nixpkgs.nixlore.dev>
In-Reply-To: <347605.rc1795538657@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.rc1795538657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1795608217
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -43,6 +100,11 @@ in {
>        "/var/lib/flatpak/exports"
>      ];
>  
> +    system.activationScripts.flatpak-setup = ''

> I've used this before in nix-flatpak and it always failed at startup due to not having internet when using NetworkManager. What is being done to avoid this here?

Yes you're right, although I haven't noticed this issue before i think it will be a good idea adding a systemd service definition to prevent this issue from happening?
I think something like this would work.
```nix
systemd.services.flatpak-setup = {
  description = "Flatpak package management";
  wantedBy = [ "multi-user.target" ];
  after = [ "network-online.target" ];
  wants = [ "network-online.target" ];
  path = [ pkgs.flatpak ];
  script = ''
    ${manageFlatpaks}
  '';
  serviceConfig = {
    Type = "oneshot";
    RemainAfterExit = true;
  };
};
```
