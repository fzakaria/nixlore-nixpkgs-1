From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pynitrokey: 0.4.40 -> 0.4.42
Date: Sat, 18 Nov 2023 10:57:55 +0000
Message-ID: <265789.r1738378169@nixpkgs.nixlore.dev>
In-Reply-To: <265789@nixpkgs.nixlore.dev>
References: <265789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265789#pullrequestreview-1738378169
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265789` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- nitrokey-app2
- nitrokey-app2.dist

  6 packages built:

- pynitrokey
- pynitrokey.dist
- python310Packages.nethsm
- python310Packages.nethsm.dist
- python311Packages.nethsm
- python311Packages.nethsm.dist

nitrokey-app2 fails to build because of version constraints. I think these were fixed before by  pythonRelaxDepsHook, since it relaxes the inherited constraints by pynitrokey and nethsm (I used to assume the hook is meant to relax the *current* package's deps, which it doesn't because it runs during *postBuild*. Instead it relaxes the produced wheel, i.e. relaxes dep constraints for *downstream* packages). For example without the hook, nitrokey-app2 shows:
```
ERROR Missing dependencies:
        pynitrokey>=0.4.38
        protobuf<4.0.0,>=3.17.3
        pynitrokey>=0.4.38
        nethsm<0.5,>=0.4 -> typing_extensions~=4.3.0
        pynitrokey>=0.4.38
        click<=8.1.3,>=8.0
        pynitrokey>=0.4.38
        cryptography<44,>=41.0.4
        pynitrokey>=0.4.38
        typing_extensions~=4.3.0
        pynitrokey>=0.4.38
        python-dateutil~=2.7.0
```
