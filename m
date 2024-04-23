From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ydotool: refactor ; nixos/ydotool: init module & nixosTest
Date: Tue, 23 Apr 2024 17:14:08 +0000
Message-ID: <303745.c2072964893@nixpkgs.nixlore.dev>
In-Reply-To: <303745@nixpkgs.nixlore.dev>
References: <303745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303745#issuecomment-2072964893
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking something like this:

  Test file
`nixos/tests/ydotool.nix`:
```nix
import ./make-test-python.nix ({ pkgs, lib, ... }: let
  textInput = "This works.";
in {
  name = "ydotool";

  meta = {
    maintainers = with lib.maintainers; [ OPNA2608 quantenzitrone ];
  };

  nodes = {
    headless = { config, ... }: {
      imports = [
        ./common/user-account.nix
      ];

      users.users.alice.extraGroups = [ "ydotool" ];

      programs.ydotool.enable = true;

      services.getty.autologinUser = "alice";
    };

    x11 = { config, ... }: {
      imports = [
        ./common/user-account.nix
        ./common/auto.nix
        ./common/x11.nix
      ];

      users.users.alice.extraGroups = [ "ydotool" ];

      programs.ydotool.enable = true;

      test-support.displayManager.auto = {
        enable = true;
        user = "alice";
      };

      services.xserver.windowManager.dwm.enable = true;
      services.displayManager.defaultSession = lib.mkForce "none+dwm";

      environment = {
        etc."gui-text".text = textInput;
        systemPackages = with pkgs; [ gnome.zenity ];
      };
    };

    wayland = { config, ... }: {
      imports = [
        ./common/user-account.nix
        ./common/auto.nix
        ./common/x11.nix
      ];

      users.users.alice.extraGroups = [ "ydotool" ];

      programs.ydotool.enable = true;

      test-support.displayManager.auto = {
        enable = true;
        user = "alice";
      };

      programs.miriway.enable = true;
      services.displayManager.defaultSession = lib.mkForce "miriway";

      environment = {
        etc."gui-text".text = textInput;
        systemPackages = with pkgs; [ gnome.zenity ];
      };
    };
  };

  enableOCR = true;

  testScript = { nodes, ... }: ''
    def as_user(cmd: str):
      """
      Return a shell command for running a shell command as a specific user.
      """
      return f"sudo -u alice -i {cmd}"

    def ask_for_input():
      """
      Return a command to spawn a window that asks for input. The input will be sent to /tmp/output.
      """
      return as_user("zenity --entry --text 'Enter input:' > /tmp/output &")

    start_all()

    # Headless
    headless.wait_for_unit("multi-user.target")
    headless.wait_for_text("alice")
    headless.succeed(as_user("ydotool type 'echo ${textInput} > /tmp/output'")) # text input
    headless.succeed(as_user("ydotool key 28:1 28:0")) # text input
    headless.screenshot("headless_input")
    headless.wait_for_file("/tmp/output")
    headless.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input

    # X11
    x11.wait_for_x()
    x11.execute(ask_for_input())
    x11.wait_for_text("Enter input")
    x11.succeed(as_user("ydotool type -f /etc/gui-text")) # text input
    x11.screenshot("x11_input")
    x11.succeed(as_user("ydotool mousemove -a 400 110")) # mouse input
    x11.succeed(as_user("ydotool click 0xC0")) # mouse input
    x11.wait_for_file("/tmp/output")
    x11.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input

    # Wayland
    wayland.wait_for_x()
    wayland.execute(ask_for_input())
    wayland.wait_for_text("Enter input")
    wayland.succeed(as_user("ydotool type -f /etc/gui-text")) # text input
    wayland.screenshot("wayland_input")
    wayland.succeed(as_user("ydotool mousemove -a 350 200")) # mouse input
    wayland.succeed(as_user("ydotool click 0xC0")) # mouse input
    wayland.wait_for_file("/tmp/output")
    wayland.wait_until_succeeds("grep '${textInput}' /tmp/output") # text input
  '';
})

```
\+ a corresponding entry in `nixos/tests/all-tests.nix`

This tests keyboard functionality on tty, X11 & Wayland, and mouse functionality on X11 & Wayland.
