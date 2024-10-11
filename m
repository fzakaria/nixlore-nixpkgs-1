From: "tpdns90321" <tpdns90321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DRBD systemd service cannot start
Date: Fri, 11 Oct 2024 13:49:42 +0000
Message-ID: <347908.c2407458908@nixpkgs.nixlore.dev>
In-Reply-To: <347908@nixpkgs.nixlore.dev>
References: <347908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347908#issuecomment-2407458908
X-GitHub-Login: tpdns90321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
# Fix drbd service PATH issue
systemd.services.drbd.path = with pkgs; [
"${drbd}/bin:${drbd}/sbin:${coreutils}/bin:${util-linux}/bin:${systemd}/bin"
];
# Fix Wrong Services Type problem. When use Default service type, This command run and immediately stop.
# So I add two option, OneShot and RemainAfterExit.
systemd.services.drbd.serviceConfig.Type = "oneshot";
systemd.services.drbd.serviceConfig.RemainAfterExit = "true";
```
