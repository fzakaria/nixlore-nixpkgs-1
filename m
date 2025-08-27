From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 27 Aug 2025 21:11:40 +0000
Message-ID: <413932.c3229755577@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3229755577
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the system76 thelio-mira-b4-n3 desktop, with the "Radeon RX 7900 XT/7900 XTX/7900 GRE/7900M". https://tech-docs.system76.com/models/thelio-mira-b4-n3/README.html

When I tried the 6.6.* kernels I still had the same issue. It didn't help.

Which is odd, because this problem only started after installing 25.05 (might have been several weeks after, not sure now).

I had to install the fix from the referenced page to solve:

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
    '';
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = false;
      User = "root";
    };
  };
}
```

Even then, when I installed the kludge to get the system76-thelio-io module (see #436053) the problem occurred again. Until I unloaded the module. So I probaby need to add that to the above scripts also.

On my system system76-io doesn't do anything, but theorize on computers where it is needed it might cause problems.

I haven't yet tested this under a lot of different combination; e.g. I haven't used wifi since.
