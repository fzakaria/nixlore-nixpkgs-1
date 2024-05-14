From: "EricTheMagician" <EricTheMagician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fw-ectool: unstable-2022-12-03 -> 0-unstable-2023-12-15, switch upstream
Date: Tue, 14 May 2024 13:36:53 +0000
Message-ID: <302719.c2110267975@nixpkgs.nixlore.dev>
In-Reply-To: <302719@nixpkgs.nixlore.dev>
References: <302719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302719#issuecomment-2110267975
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This was a breaking change for me (Framework 13th gen Intel).
> 
> ```
> $ sudo nix run nixpkgs/nixos-23.11#fw-ectool led power red
> $ sudo nix run nixpkgs#fw-ectool led power red            
> Missing Chromium EC memory map.
> Cannot find I2C adapter
> Unable to establish host communication
> Couldn't find EC
> $ 
> ```

I tried asking upstream and this was the response:
```
> Can someone test this command on a 13th gen intel cpu?
> sudo ectool led power red .
> ...

Unfortunately, the modern devices don’t expose support for red on the power LED. 
That having been said, you still shouldn’t get that error. 
Can you check whether the module cros_ec_lpcs is loaded? 
If not, no EC communication will work. :slight_smile:
```
Source: [official framework forum](https://community.frame.work/t/exploring-the-embedded-controller/12846/187)
