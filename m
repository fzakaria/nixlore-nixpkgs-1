From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: 0.4.1 -> 0.5.2
Date: Fri, 21 Jun 2024 13:09:43 +0000
Message-ID: <318647.c2182725474@nixpkgs.nixlore.dev>
In-Reply-To: <318647@nixpkgs.nixlore.dev>
References: <318647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318647#issuecomment-2182725474
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out a few issues, I'm testing some things and will update if I find anything.

One of the issues is that `INSTALLATION_METHOD_PACKAGE_MANAGER` and `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR` are being set incorrectly, they should be set using `--property:DefineConstants=INSTALLATION_METHOD_PACKAGE_MANAGER,NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR`.
I'm gonna try to make the build process more similar to the ones in the GHA logs.

Correction: `INSTALLATION_METHOD_PACKAGE_MANAGER` needs to be set using `DefineConstants`, `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR` seems to be an env var??? I'll leave it on `--property` for now and see if it works.
