From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Thunderbird Beta
Date: Sat, 02 Nov 2024 16:31:33 +0000
Message-ID: <346604.c2453040938@nixpkgs.nixlore.dev>
In-Reply-To: <346604@nixpkgs.nixlore.dev>
References: <346604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346604#issuecomment-2453040938
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until an official nixpkg for thunderbird-beta is rolled out, you can override the current thunderbird nixpkg with the following:


```
thunderbird-beta =
            pkgs.wrapThunderbird
              (pkgs.thunderbird-bin-unwrapped.override {
                generated = {
                  version = "132.0b6";
                  sources = [
                    {
                      url = "https://download-installer.cdn.mozilla.net/pub/thunderbird/releases/132.0b6/linux-x86_64/en-US/thunderbird-132.0b6.tar.bz2";
                      arch = "linux-x86_64";
                      locale = "en-US";
                      sha256 = "sha256-So0FdYfrd+PzTsW4mQbxyeS5osvKfPUHW4azffvpGKk=";
                    }
                  ];
                };
              })
              {
                applicationName = "thunderbird";
                pname = "thunderbird-bin";
                desktopName = "Thunderbird";
              };
```
                    

Note: If you are new to overrides, be sure to update the version number, url, arch, locale, and base64 hash line to the beta version source you choose.

Full credit for this override goes to https://github.com/letThemPlay
