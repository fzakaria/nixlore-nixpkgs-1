From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.14.0 -> 1.14.1
Date: Sat, 28 Oct 2023 06:36:49 +0000
Message-ID: <261790.c1783722607@nixpkgs.nixlore.dev>
In-Reply-To: <261790@nixpkgs.nixlore.dev>
References: <261790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261790#issuecomment-1783722607
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just take `src` out of the newest derivation - i.e. something like this should do it:
```
system.environmentPackages = [
  (older-nixpkgs.pcloud.override {
    src = nixpkgs-master.pcloud.src;
  })
];
```
