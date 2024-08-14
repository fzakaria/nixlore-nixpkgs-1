From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot-builder: Allow characters like before
Date: Wed, 14 Aug 2024 00:02:02 +0000
Message-ID: <334473.c2287447195@nixpkgs.nixlore.dev>
In-Reply-To: <334473@nixpkgs.nixlore.dev>
References: <334473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334473#issuecomment-2287447195
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, new changes. No longer reverting the assertion. Just making it much more specific, to account for A) A bug we've apparently always had and never known about, and B) Incompatible behavior with the new boot counting feature.

The regex now matches anything for the specialisation, excluding for any boot count suffix. The aforementioned assertion, along with the fact that a name with a boot count suffix would have errored in the past, should make this both safe and maximally compatible.
