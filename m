From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine nvenc error `Cannot load libcuda.so.1`, defaulting to software encoding
Date: Fri, 22 Dec 2023 04:01:23 +0000
Message-ID: <272221.c1867209998@nixpkgs.nixlore.dev>
In-Reply-To: <272221@nixpkgs.nixlore.dev>
References: <272221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272221#issuecomment-1867209998
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@devusb fwiw,
```
❯ nix build -I nixpkgs=flake:github:NixOS/nixpkgs/master -f '<nixpkgs>' --arg config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; cudaEnableForwardCompat = false; allowUnfree = true; }' -L sunshine --print-out-paths 
/nix/store/fwqg9qb6cn5sczacc0gy9scnyi4bh8fh-sunshine-0.21.0
```
works fine, so maybe that was just a nixos-unstable issue at the time
