From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: patch to support linux 6.8
Date: Thu, 28 Mar 2024 08:16:59 +0000
Message-ID: <297430.c2024643035@nixpkgs.nixlore.dev>
In-Reply-To: <297430@nixpkgs.nixlore.dev>
References: <297430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297430#issuecomment-2024643035
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Krutonium If the Gnome addon you're using is based on `ddcutil` then you're not using `ddcci-driver` at all. `ddcutil` talks directly over the `i2c` device, not via the `ddcci` kernel module. In fact you can remove the `ddcci-driver` package from your `extraModulePackages` altogether if `ddcutil` is all you need, as long as you make sure `i2c-dev` is in your `boot.kernelModules`.
