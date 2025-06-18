From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Wed, 18 Jun 2025 00:55:51 +0000
Message-ID: <417684.c2982258267@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982258267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check if the following command causes the sigill? If so, I'd really want to defer to the package maintainers.

```
nix-shell -p "python3.withPackages (ps: [ ps.onnxruntime ] )" --command "python3 -c 'import onnxruntime'"
