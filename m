From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Thu, 11 Jul 2024 10:00:24 +0000
Message-ID: <326272.c2222524577@nixpkgs.nixlore.dev>
In-Reply-To: <326272@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#issuecomment-2222524577
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note:** I just saw that there is a PR draft for an older version of this driver, see #246503. As @totoroot mentions there, he hit a roadblock concerning the loading of the binary firmware files which the driver expects in a fixed location (outside `/nix/store`). My PR handles that by redirection `fopen()` calls to the corresponding location in the `/nix/store` (very similar to what was done in #260715 in another context).
