From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webcord: pass --enable-wayland-ime to electron under wayland session with NIXOS_OZONE_WL=1
Date: Mon, 03 Jun 2024 21:28:04 +0000
Message-ID: <316993.c2146155128@nixpkgs.nixlore.dev>
In-Reply-To: <316993@nixpkgs.nixlore.dev>
References: <316993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316993#issuecomment-2146155128
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oops, totally missed that! Had the idea weeks ago before that draft was posted but only authored this commit today.

my main rationale for this is to be able to easily use --enable-wayland-ime, which is crucial for getting virtual keyboard support on electron apps, and makes it consistent with the way I do it with chrome, brave, and all the other electron apps I use. Without that override, the virtual keyboard is never summoned, making the app totally inaccessible for anyone who needs a touch keyboard.

In my opinion it's a far more flexible and consistent solution when you are doing small overrides like this for several applications, or want to easily configure it with options in your own modules.
