From: "andersrh" <andersrh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron-cash: 4.2.10 -> 4.3.1
Date: Mon, 15 Jan 2024 13:20:03 +0000
Message-ID: <281086.c1892165331@nixpkgs.nixlore.dev>
In-Reply-To: <281086@nixpkgs.nixlore.dev>
References: <281086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281086#issuecomment-1892165331
X-GitHub-Login: andersrh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> getting this warning when starting, not sure if thats a big problem though:
> 
> ```
> Electron Cash was unable to find the secp256k1 library on this system. Elliptic curve cryptography operations will be performed in slow Python-only mode.
> ```

it's not a problem. Electron Cash falls back to Python libraries for signing transactions, when secp256k1 is not available. as it states. it's slower but it'll still work. In practice I haven't felt a real difference though. In the future I may make a new PR with secp256k1 included, but didn't figure out how to include it in the package yet.
