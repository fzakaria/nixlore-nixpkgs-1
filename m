From: "cooparo" <cooparo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cisco Packet Tracer 8 install broken
Date: Sat, 09 Nov 2024 11:28:03 +0000
Message-ID: <291445.c2466180137@nixpkgs.nixlore.dev>
In-Reply-To: <291445@nixpkgs.nixlore.dev>
References: <291445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291445#issuecomment-2466180137
X-GitHub-Login: cooparo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me doesn't even install.
When I added the package `ciscoPacketTracer8` to home-manager or configuration.nix, I get:
 ```shell
 > ***
 > Unfortunately, we cannot download file CiscoPacketTracer822_amd64_signed.deb automatically.
 > Please go to https://www.netacad.com to download it yourself, and add it to the Nix store
 > using either
 >   nix-store --add-fixed sha256 CiscoPacketTracer822_amd64_signed.deb
 > or
 >   nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb
 >
 > ***
```
then I: 
- downloaded the `Packet_Tracer822_amd64_signed.deb` file from cisco website
- addded to nix store with `nix-store --add-fixed sha256 CiscoPacketTracer822_amd64_signed.deb`, got `/nix/store/6562jz9mm4cika220bjxhbh42chp33hr-Packet_Tracer822_amd64_signed.deb`, so seems added successfully
- then, I rebuild and i get again same error "Unfortunately, we cannot download file CiscoPacketTracer822_amd64_signed.deb automatically. [...]"

Same happens for prev version of the pkgs `ciscoPacketTracer7`, or with `nix-prefetch-url --type sha256 file:///path/to/CiscoPacketTracer822_amd64_signed.deb` (instead of `nix-store --add-fixed`)
