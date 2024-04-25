From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: no root for wpa-supplicant
Date: Thu, 25 Apr 2024 12:15:59 +0000
Message-ID: <305722.c2077043279@nixpkgs.nixlore.dev>
In-Reply-To: <305722@nixpkgs.nixlore.dev>
References: <305722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305722#issuecomment-2077043279
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes sense: wpa-supplicant likely doesn't have access to the socket that wpa_cli (a private file owned by root?).

Yeah, strange design choice, though.
We could patch wpa_cli to create the socket with the right permissions for wpa_supplicant, but I don't think it's worth it. Still, as a breaking change it will have to be documented in the release notes.
