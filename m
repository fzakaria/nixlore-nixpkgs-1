From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {segger-jlink,nrfconnect,nrf-command-line-tools}: drop
Date: Tue, 05 Nov 2024 18:27:43 +0000
Message-ID: <353880.c2457885367@nixpkgs.nixlore.dev>
In-Reply-To: <353880@nixpkgs.nixlore.dev>
References: <353880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353880#issuecomment-2457885367
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not agree on the removal (yet). The QT4 "vulnerability" is opt-in, the user has to specify 

```
config = {
              allowUnfree = true;
              segger-jlink.acceptLicense = true;
              permittedInsecurePackages = [
                "segger-jlink-qt4-796s"
              ];
            };
```

Which, in my opinion, is an adequate safeguard.

The Segger JLink tools and those which depend on it are industry-standard tools and required by engineers around the globe to do their job. I stand by my comment in https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1644329222 , "It would be nice for NixOS to evolve from a project for ambitions hobbyists into a system which supports real-world software.".

Ideally, we would get Segger to upgrade their stack to a newer version of QT.

Also, re: headless versions - even the core JLinkExe needs QT4 to display a license prompt window.
