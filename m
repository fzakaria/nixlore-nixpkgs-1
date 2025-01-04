From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] houdini: 20.5.370 -> 20.5.445
Date: Sat, 04 Jan 2025 11:17:44 +0000
Message-ID: <361799.c2571258501@nixpkgs.nixlore.dev>
In-Reply-To: <361799@nixpkgs.nixlore.dev>
References: <361799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361799#issuecomment-2571258501
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why fixed-output:
the contents of houdini-runtime is result of self-extraction of installer provided by the vendor. It does not depend on anything except that installer.
When it was not a fixed-output derivation - every time you updated your system you needed to rebuild houdini-runtime from original installer archive, and that archive was being garbage collected all the time - so that all caused a bunch of inconveniences, and took way too much space, since the installer archive is 2+ GB, and houdini-runtime is similarly 2+ GB, and you don't want multiples of them for each system rebuild, especially since they are the same.

but are you experiencing any problems with it being fixed-output now?
