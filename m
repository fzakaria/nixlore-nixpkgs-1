From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hostapd: set default channel to auto
Date: Mon, 02 Dec 2024 05:07:36 +0000
Message-ID: <342573.c2510591318@nixpkgs.nixlore.dev>
In-Reply-To: <342573@nixpkgs.nixlore.dev>
References: <342573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342573#issuecomment-2510591318
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIUC this results in the default wireless configuration failing an assertion. My `services.hostapd.radios` block only contains `countryCode` and `networks`. I could add an explicit channel to work around this, but it seems nicer if the default configuration works.

Defaults:

```nix
channel = mkOption {
  default = 0;
```

```nix
capabilities = mkOption {
  type = types.listOf types.str;
  default = ["HT40" "HT40-" "SHORT-GI-20" "SHORT-GI-40"];
```

Which fail this assertion:

```nix
{
  assertion = (radioCfg.wifi4.enable && builtins.elem "HT40-" radioCfg.wifi4.capabilities) -> radioCfg.channel != 0;
  message = ''hostapd radio ${radio}: using ACS (channel = 0) together with HT40- (wifi4.capabilities) is unsupported by hostapd'';
}
```
