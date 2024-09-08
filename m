From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytr: 0.2.2 -> 0.2.4
Date: Sun, 08 Sep 2024 09:31:20 +0000
Message-ID: <340371.c2336615808@nixpkgs.nixlore.dev>
In-Reply-To: <340371@nixpkgs.nixlore.dev>
References: <340371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340371#issuecomment-2336615808
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downloading the documents with dl_docs, which is kinda the main use case for me for the application.
Since 0.2.2 pytr uses Babel for the localization, before it was working fine (I had pytr packaged in my flake and tried to nixpkgs yesterday as I recognized that it was packaged)
0.2.2 does crash for me after downloading with the error above on trying to initialize zoneinfo, which replaces pytz since python 3.9, but Babel still has optional pytz support (as they still support 3.8), and that is unbreaking the timezone parsing for me when running dl_docs.

I shortly tested zoneinfo on a plain python interpreter, that worked fine, so at that moment idk where it breaks, as we are setting tzpath on compilation to some valid patches.
