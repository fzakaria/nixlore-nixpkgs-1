From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_code-cursor_0.45.11_=E2=86=92_0.46.8?=
Date: Wed, 19 Mar 2025 19:03:27 +0000
Message-ID: <386176.c2737729774@nixpkgs.nixlore.dev>
In-Reply-To: <386176@nixpkgs.nixlore.dev>
References: <386176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386176#issuecomment-2737729774
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tmm1 How can I get the version number of the current stable version? I would prefer not to have to build and run cursor to get it. (I know the update API will return a version number in the JSON when asking for an update from a prior build. How do we get this for the /updates/api/download/stable... endpoint?)

Ideally, our update script would:
1. Ask for the current stable version. If we already have that, exit.
2. Get the url and version for each of the four supported platform/arch combos, confirming they all have the same version. If they don't match, exit.
3. Download and calculate the hash for each
4. Update the version and the list of downloadable files in the code-cursor derivation

Even if you can guarantee the stable version will have the same version built across Linux/macos on both architectures (this has not always been true in the past), we normally don't build and run within the update script. Typically, we look at the list of releases, pick the latest version, and go from there. If I can ask for the URL and version number for each supported platform, I can make it work.
