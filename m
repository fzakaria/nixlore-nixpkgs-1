From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ModemManager.service does not start automatically by enabling the service
Date: Wed, 18 Sep 2024 23:06:40 +0000
Message-ID: <270809.c2359602099@nixpkgs.nixlore.dev>
In-Reply-To: <270809@nixpkgs.nixlore.dev>
References: <270809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270809#issuecomment-2359602099
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar issue with the unlock script not being run. If I run ModemManager manually it works. I tried the above work around to set the path, but it does not help.

My unlock script, which I found somewhere, has the following at the top:
```
#!/run/current-system/sw/bin/bash

# SPDX-License-Identifier: CC0-1.0
# 2023 Thilo-Alexander Ginkel <thilo@ginkel.com>
#
# Lenovo-shipped Fibocom FM350-GL (14c3:4d75) FCC unlock

if [[ "$FCC_UNLOCK_DEBUG_LOG" == '1' ]]; then
    exec 3>&1 4>&2
    trap 'exec 2>&4 1>&3' 0 1 2 3
    exec 1>>/var/log/mm-fm350-fcc.log 2>&1
fi
```
To debug this I had to enable logging, which meant setting `FCC_UNLOCK_DEBUG_LOG`.

I am not sure the proper way to set this, so I just modified the script with:
```sh
FCC_UNLOCK_DEBUG_LOG=1
```
