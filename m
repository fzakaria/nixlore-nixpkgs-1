From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mirakurun: should set fetchSubmodule = true; and other issues
Date: Tue, 29 Apr 2025 14:00:46 +0000
Message-ID: <402314.c2839045644@nixpkgs.nixlore.dev>
In-Reply-To: <402314@nixpkgs.nixlore.dev>
References: <402314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402314#issuecomment-2839045644
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding 1, the current expectation is that you add each tuner to [`services.mirakurun.tunerSettings`](https://search.nixos.org/options?channel=24.11&show=services.mirakurun.tunerSettings&from=0&size=50&sort=relevance&type=packages&query=mirakurun).

Here's an example:
```nix
let
  zap = "${pkgs.v4l-utils}/bin/dvbv5-zap";
  channelConf = pkgs.fetchFromGitHub {
    owner = "Chinachu";
    repo = "dvbconf-for-isdb";
    ...
  };
  isdbs "${channelConf}/conf/dvbv5_channels_isdbs.conf";
  isdbt = "${channelConf}/conf/dvbv5_channels_isdbt.conf";
in
[
  {
    name = "PT3-S1";
    types = [ "BS" "CS" ];
    command = "${zap} -a 0 -c ${isdbs} -r -P <channel>";
    dvbDevicePath = "/dev/dvb/adapter0/dvr0";
    decoder = lib.getExe pkgs.aribb25;
    isDisabled = false;
  }
  {
    name = "PT3-S2";
    types = [ "BS" "CS" ];
    command = "${zap} -a 2 -c ${isdbs} -r -P <channel>";
    dvbDevicePath = "/dev/dvb/adapter2/dvr0";
    decoder = lib.getExe pkgs.aribb25;
    isDisabled = false;
  }
  {
    name = "PT3-T1";
    types = [ "GR" ];
    command = "${zap} -a 1 -c ${isdbt} -r -P <channel>";
    dvbDevicePath = "/dev/dvb/adapter1/dvr0";
    decoder = lib.getExe pkgs.aribb25;
    isDisabled = false;
  }
  {
    name = "PT3-T2";
    types = [ "GR" ];
    command = "${zap} -a 3 -c ${isdbt} -r -P <channel>";
    dvbDevicePath = "/dev/dvb/adapter3/dvr0";
    decoder = lib.getExe pkgs.aribb25;
    isDisabled = false;
  }
]
```
But I just skimmed through the upstream code and found that there's an autodetection logic for tuners so maybe it's a good idea to make that work in NixOS.

https://github.com/Chinachu/Mirakurun/blob/61c4155d2535c56fbf6fd379c5e8aba779fd642b/src/Mirakurun/config.ts#L268-L309

Regarding 3, Nixpkgs packages the aribb25 program from VideoLAN. It's mostly identical to arib-b25-stream-test, but with different command names.

I'm not sure about 2. The polkit NixOS module should be able to pick up policies installed through `environment.systemPackages`.

https://github.com/NixOS/nixpkgs/blob/fbc071e5c11e23fba50037de37268e3d8a1858eb/nixos/modules/security/polkit.nix#L79
https://github.com/NixOS/nixpkgs/blob/fbc071e5c11e23fba50037de37268e3d8a1858eb/pkgs/by-name/po/polkit/package.nix#L130-L147

Are you sure polkit itself is enabled on your system?
