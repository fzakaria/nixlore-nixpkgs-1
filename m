From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Excessive CPU/Memory utilization evaluating cross-compiled packages causing OOMs during evaluation
Date: Sat, 28 Sep 2024 20:47:53 +0000
Message-ID: <338231.c2380891176@nixpkgs.nixlore.dev>
In-Reply-To: <338231@nixpkgs.nixlore.dev>
References: <338231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338231#issuecomment-2380891176
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cause is the override function introduced in #169475. Bypassing it makes cross evals of python apps much cheaper.

Ah this is the culprit! Applying the patch fixes the unsolved mystery of evaluation failures plaguing my hydra for an entire year and counting.
