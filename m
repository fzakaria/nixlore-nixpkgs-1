From: "sushanta-neupane" <sushanta-neupane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice: bold text rendering issue due to incompatiblility with newer freetype
Date: Fri, 06 Sep 2024 03:48:28 +0000
Message-ID: <279314.c2333181082@nixpkgs.nixlore.dev>
In-Reply-To: <279314@nixpkgs.nixlore.dev>
References: <279314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279314#issuecomment-2333181082
X-GitHub-Login: sushanta-neupane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@66Leo66  
I encountered the same bold fonts rendering issue in WPS Office, and I found a solution that worked perfectly for me.

The problem seems to be related to changes in FreeType versions after 2.13.0, which causes bold text to appear as black blobs or render incorrectly. Thankfully, someone documented a working fix in detail here:
[](https://slackalaxy.com/2024/08/10/wps-office-bold-fonts-problems/)

In short, you can either:

    Compile a patched version of FreeType 2.13.0 and make WPS Office use it exclusively (so it doesn’t affect the rest of your system), or

    Downgrade FreeType system-wide to 2.13.0 (less recommended unless you're aware of the potential side effects).

I personally followed the first method, and it resolved the issue without touching my system-wide libraries.
