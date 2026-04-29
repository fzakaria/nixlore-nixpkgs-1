From: "k3dom" <k3dom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: dsnote
Date: Wed, 29 Apr 2026 11:10:30 +0000
Message-ID: <306838.c4343143283@nixpkgs.nixlore.dev>
In-Reply-To: <306838@nixpkgs.nixlore.dev>
References: <306838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306838#issuecomment-4343143283
X-GitHub-Login: k3dom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   For anyone wanting a workaround before this is packaged in nixpkgs: I got Speech Note / dsnote running via Flatpak using [`nix-flatpak`](https://github.com/gmodena/nix-flatpak).

   In my flake I import the nix-flatpak NixOS module:

   ```nix
   inputs.nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

   # ...
   modules = [
     inputs.nix-flatpak.nixosModules.nix-flatpak
     ./configuration.nix
   ];
 ```

 Then in my NixOS config:

 ```nix
   { config, lib, ... }:

   {
     programs.ydotool = {
       enable = true;

       # Flatpak apps keep the user's primary group, but drop supplementary
       # groups. Using "users" makes the ydotool socket accessible from the
       # Speech Note Flatpak sandbox.
       group = "users";
     };

     services.flatpak = {
       enable = true;
       update.auto.enable = true;

       packages =
         [
           "net.mkiol.SpeechNote"
         ]
         # I have a custom nvidia module, only enable the addon when
         # I am on a machine with this module enabled
         ++ lib.optionals config.modules.system.nvidia.enable [
           "net.mkiol.SpeechNote.Addon.nvidia"
         ];

       overrides."net.mkiol.SpeechNote" = {
         # Needed for "insert into active window" on Wayland.
         Context.filesystems = [
           "/run/ydotoold"
         ];

         Environment.YDOTOOL_SOCKET = "/run/ydotoold/socket";
       };
     };
   }
 ```

The important bits for Wayland text insertion were enabling `programs.ydotool`, making its group visible to the Flatpak sandbox, bind-mounting `/run/ydotoold`, and setting `YDOTOOL_SOCKET`. Hope that helps anybody stumbling upon this issue :)
