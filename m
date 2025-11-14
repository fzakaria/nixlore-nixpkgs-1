From: "ThatAnonyG" <ThatAnonyG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Fri, 14 Nov 2025 06:09:11 +0000
Message-ID: <413932.c3531017620@nixpkgs.nixlore.dev>
In-Reply-To: <413932@nixpkgs.nixlore.dev>
References: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932#issuecomment-3531017620
X-GitHub-Login: ThatAnonyG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who wasted an entire week on this please try this solution. This worked for me. Try disabling the bluetooth as well if wifi alone doesn't work.

```
{pkgs, ...}: {
  environment.etc."systemd/system-sleep/hibernate-fix.sh" = {
    text = ''
      #!/bin/sh

      WiFiModule=rtw89_8852ae

      case "$1 $2" in
        "pre hibernate" | "pre suspend-then-hibernate")
          echo "$(date) PRE HIBERNATE: Unloading WiFi module $WiFiModule" >> /var/log/hibernate-fix.log
          ${pkgs.kmod}/bin/modprobe -r $WiFiModule
          ;;
        "post hibernate" | "post suspend-then-hibernate")
          echo "$(date) POST HIBERNATE: Loading WiFi module $WiFiModule" >> /var/log/hibernate-fix.log
          ${pkgs.kmod}/bin/modprobe $WiFiModule
          ;;
        *)
          :
          ;;
      esac
    '';
    mode = "0755";
  };
}
```
