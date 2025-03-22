From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/syncthing: add missing `--fail` to `curl`
Date: Sat, 22 Mar 2025 16:38:24 +0000
Message-ID: <390742.c2745347942@nixpkgs.nixlore.dev>
In-Reply-To: <390742@nixpkgs.nixlore.dev>
References: <390742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390742#issuecomment-2745347942
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @dpc

Wanted to chime in and say, that a rebuild would fail because of this when having the following options set to false:
```Nix
services.syncthing.settings = {
  overrideDevice = false;
  overrideFolder = false;
}
```
I get an error for the `syncthing-init.service`.

Console Output of manually running the service command
```
env RUNTIME_DIRECTORY=/tmp bash -x /nix/store/qngqpx8bmwh98hdmkmxipqjyyl6l3lqn-merge-syncthing-config
+ set -efu
+ umask 0077
+ curl -X PUT -d true 127.0.0.1:8384/rest/config/relaysEnabled
+ /nix/store/ag4wrj6qc542q7l67ld6i1pwbcp1cjq4-libxml2-2.13.6-bin/bin/xmllint --xpath 'string(configuration/gui/apikey)' /home/taki/.config/syncthing/config.xml
+ printf 'X-API-Key: '
+ cat /tmp/api_key
+ /nix/store/ipyzblpplw889rdvmm7sw8r3kf24p6c2-curl-8.12.1-bin/bin/curl --fail -sSLk -H @/tmp/headers --retry 1000 --retry-delay 1 --retry-all-errors -X PUT -d true 127.0.0.1:8384/rest/config/relaysEnabled
curl: (22) The requested URL returned error: 404
curl: (22) The requested URL returned error: 404
curl: (22) The requested URL returned error: 404
```
I'm not _entirely_ sure if it's really related to my syncthing settings, as I wouldn't want my current devices and folders to get removed by testing it on `true`.

At least removing the `--fail` flag on that `curl` worked for me.

It could be that it's just me. If that is the case, please let me know.
