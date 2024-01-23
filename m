From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 13:45:43 +0000
Message-ID: <279952.c1906087741@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#issuecomment-1906087741
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the order of the outputs matters, and lib should not come after static as it will move all the libraries out of the static output and into the lib output

That's a regression after the cuda12 fixes then, and we should PR a fix separately. I thought we'd just update the manifest generator and remove these `outputs = ... ++ ...` hacks
