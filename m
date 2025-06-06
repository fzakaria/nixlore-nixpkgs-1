From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/influxdb2: liveness check is broken when listening on 0.0.0.0 with port different from 8086
Date: Fri, 06 Jun 2025 09:56:55 +0000
Message-ID: <414261.c2948720664@nixpkgs.nixlore.dev>
In-Reply-To: <414261@nixpkgs.nixlore.dev>
References: <414261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414261#issuecomment-2948720664
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it should, though, if my understanding is correct, I would have to specify bind-address as `:8086`, not `0.0.0.0:8086` or `:::8086`, otherwise this code will compose a broken url like `http://0.0.0.0:80`.

In my opinion it's better to let user override liveliness check url, it might be convenient if, for example, the user wants to test some external URL of their nginx proxy, etc.
