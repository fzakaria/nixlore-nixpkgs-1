From: "AveryanAlex" <AveryanAlex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{wg-quick,wireguard}: add AmneziaWG support
Date: Mon, 27 Jan 2025 12:48:50 +0000
Message-ID: <341663.c2615674896@nixpkgs.nixlore.dev>
In-Reply-To: <341663@nixpkgs.nixlore.dev>
References: <341663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341663#issuecomment-2615674896
X-GitHub-Login: AveryanAlex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @averyanalex Did you consider adding a `package` option? I think that would be more flexible than `type`. I didn't see anything obvious that requires conditional logic on `type`.

Sounds like a very good idea. But how we will add required kernel modules? Maybe just check used packages for pname == "amneziawg-tools" and "wireguard-tools"? And what about binary names? `lib.getExe` for main bin and `${pkg.meta.mainProgram}-quick` for wg-quick util?
