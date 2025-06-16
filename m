From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.addPlugins: not allowed to refer to input path
Date: Mon, 16 Jun 2025 09:24:16 +0000
Message-ID: <417137.c2975758305@nixpkgs.nixlore.dev>
In-Reply-To: <417137@nixpkgs.nixlore.dev>
References: <417137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417137#issuecomment-2975758305
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some investigation that I made, it seems like new version of jetbrains software include a new bash script. For CLion it can be found under `${outPath}/clion/bin/clion.sh` which wasn't there before.
addPlugins does not patch this file and this leads to having the clion path inside of the file, which is prohibited.
