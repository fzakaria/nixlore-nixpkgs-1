From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus.exporters.node - not able to overwrite package
Date: Wed, 03 Dec 2025 21:39:40 +0000
Message-ID: <390891.c3608955271@nixpkgs.nixlore.dev>
In-Reply-To: <390891@nixpkgs.nixlore.dev>
References: <390891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390891#issuecomment-3608955271
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use an overlay. At least that's how I did it in my project https://github.com/ibizaman/selfhostblocks/blob/a2457e6d47303f89894cf2d919a4106f8a5d9fcb/modules/blocks/monitoring.nix#L745-L759

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      prometheus-systemd-exporter = prev.prometheus-systemd-exporter.overrideAttrs {
        src = final.fetchFromGitHub {
          owner = "ibizaman";
          repo = prev.prometheus-systemd-exporter.pname;
          # rev = "v${prev.prometheus-systemd-exporter.version}";
          rev = "next_timer";
          sha256 = "sha256-jzkh/616tsJbNxFtZ0xbdBQc16TMIYr9QOkPaeQw8xA=";
        };
  
        vendorHash = "sha256-4hsQ1417jLNOAqGkfCkzrmEtYR4YLLW2j0CiJtPg6GI=";
      };
    })
  ];
}
