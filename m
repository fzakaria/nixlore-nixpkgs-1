From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.jupyterlab No module named ipykernel_launcher with nix shell
Date: Fri, 17 May 2024 23:53:29 +0000
Message-ID: <312487.c2118501018@nixpkgs.nixlore.dev>
In-Reply-To: <312487@nixpkgs.nixlore.dev>
References: <312487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312487#issuecomment-2118501018
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for your report!

Since `jupyterlab` is a Python library/application, you need to create an environment like `nix-shell -p 'python312.withPackages (ps: with ps; [ jupyterlab ])' --run 'jupyter lab'`.
See the following section for more information.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#user-guide-user-guide
