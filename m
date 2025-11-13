From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Thu, 13 Nov 2025 23:42:10 +0000
Message-ID: <413932.c3530201435@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3530201435
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On this computer (which I haven't used for a while while I replace the CPU), I did have to shutdown wireless and bluetooth.

```
{
  pkgs,
  ...
}:

{
  systemd.services.disable-wireless-hibernate = {
    description = "Disable WiFi and Bluetooth before hibernation";
    wantedBy = [
      "hibernate.target"
      "hybrid-sleep.target"
    ];
    before = [
      "hibernate.target"
      "hybrid-sleep.target"
    ];
    script = ''
      # Disable WiFi
      ${pkgs.networkmanager}/bin/nmcli radio wifi off || true

      # Disable Bluetooth
      ${pkgs.bluez}/bin/bluetoothctl power off || true

      # Disable thelio-io
      modprobe -r system76_thelio_io || true
    '';
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = false;
      User = "root";
    };
  };

  # Optional: Create a complementary service to re-enable on resume
  systemd.services.enable-wireless-resume = {
    description = "Re-enable WiFi and Bluetooth after resume";
    wantedBy = [ "post-resume.target" ];
    after = [ "post-resume.target" ];
    script = ''
      # Re-enable WiFi
      ${pkgs.networkmanager}/bin/nmcli radio wifi on || true

      # Re-enable Bluetooth
      ${pkgs.bluez}/bin/bluetoothctl power on || true

      # Re-enable thelio-io
      modprobe system76_thelio_io || true
    '';
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = false;
      User = "root";
    };
  };
}
```

Note that "modprobe" stuff was broken. It can't find the modprobe binary. But hibernate/resume become much more reliable after I put that in, go figure.

On another older Alien computer with nvidia graphics card, I have not required this hack. So might depend on the chipset I guess.
