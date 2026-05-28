From: "petm5" <petm5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Be able to specify conditionFirstBoot in services.systemd
Date: Thu, 28 May 2026 06:28:21 +0000
Message-ID: <293112.c4561359223@nixpkgs.nixlore.dev>
In-Reply-To: <293112@nixpkgs.nixlore.dev>
References: <293112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293112#issuecomment-4561359223
X-GitHub-Login: petm5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sylvorg Seems like that was changed in commit 2b982b99acda10816cb2d5aee617003024034c1d which also added a test for `ConditionFirstBoot` functionality. 8f4b41cfd44275f3905829d46c7a158689b47e10 fixed a bug that would make every boot be considered a first boot.

It should now be possible to use by setting `systemd.services.helloworld.unitConfig.ConditionFirstBoot = "yes"`
